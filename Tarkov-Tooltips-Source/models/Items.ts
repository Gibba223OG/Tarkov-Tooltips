import Item, { ItemTask } from "./Item";
import * as LiveData from "./TarkovLiveData";
import MiniSearch from "minisearch";
import { VerifiedItemMatcher } from "./VerifiedItemMatcher";

export default class Items {
  items: Item[];
  searchIndex: MiniSearch;
  matcher: VerifiedItemMatcher | null = null;
  public lastSearchReport: any = null;

  constructor() {
    this.items = [];
  }

  // v1.01: validated Tarkov.dev catalogue with persistent per-mode cache.
  async fetchItems(_unusedMarketKey?: string, usePveMode?: boolean): Promise<void> {
    this.items = await LiveData.fetchItems(Boolean(usePveMode));
  }

  getItemsPromise(usePveMode?: boolean): Promise<Item[]> {
    return LiveData.fetchItems(Boolean(usePveMode));
  }

  initializeSearchIndex(): void {
    if (!this.itemsAreLoaded()) {
      throw new Error(
        "Can't create search index for items, no items have been loaded"
      );
    }

    this.searchIndex = new MiniSearch({
      fields: ["name", "shortName"], // fields to index for full-text search
      searchOptions: {
        fuzzy: 0.2,
        prefix: true,
        boost: {
          shortName: 1.5,
        },
      },
    });

    this.searchIndex.addAll(this.items);
    this.matcher = new VerifiedItemMatcher(this.items);
  }

  search(searchQuery: string, lowestAcceptableScore = 50, fuzzyEnabled = true): Item {
    if (!this.searchIndex || !this.matcher || !searchQuery?.trim()) return null;
    const ranked = fuzzyEnabled ? this.searchIndex.search(searchQuery) : [];
    const item = this.matcher.match(
      searchQuery,
      ranked.map(hit => ({ id: String(hit.id), score: hit.score })),
      lowestAcceptableScore,
      fuzzyEnabled
    );
    this.lastSearchReport = {
      reason: this.matcher.lastDecision,
      resultId: item?.id ?? null,
      candidates: ranked.slice(0, 4).map(r => ({id:r.id,score:r.score}))
    };
    return item;
  }

  getItemById(id: string): Item {
    if (!this.itemsAreLoaded()) {
      throw new Error("Can't get items, no items have been loaded");
    }

    const itemsMatchedByFilter: Item[] = this.items.filter(
      (item) => item.id === id
    );

    if (itemsMatchedByFilter.length === 0) {
      return null;
    }

    return itemsMatchedByFilter[0];
  }

  itemsAreLoaded(): boolean {
    if (!this.items || this.items.length === 0) {
      return false;
    }

    return true;
  }
}
