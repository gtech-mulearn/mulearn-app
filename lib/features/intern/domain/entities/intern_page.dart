/// One page of a list, as the repositories return it: its rows, whether more
/// follow, and how many rows there are in all.
typedef InternPage<T> = ({List<T> items, bool hasNext, int count});
