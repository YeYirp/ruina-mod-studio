
.method 0x06000027 <>z__ReadOnlyArray`1::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0A00002D  // ::_items
  IL_000D: ret
.end

.method 0x06000028 <>z__ReadOnlyArray`1::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00002D  // ::_items
  IL_0006: callvirt 0x0A00002E  // System.Collections.IEnumerable::GetEnumerator
  IL_000B: ret
.end

.method 0x06000029 <>z__ReadOnlyArray`1::System.Collections.ICollection.get_Count
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00002D  // ::_items
  IL_0006: ldlen
  IL_0007: conv.i4
  IL_0008: ret
.end

.method 0x0600002A <>z__ReadOnlyArray`1::System.Collections.ICollection.get_IsSynchronized
.header 0x2 8 0x0
  IL_0000: ldc.i4.0
  IL_0001: ret
.end

.method 0x0600002B <>z__ReadOnlyArray`1::System.Collections.ICollection.get_SyncRoot
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ret
.end

.method 0x0600002C <>z__ReadOnlyArray`1::System.Collections.ICollection.CopyTo
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00002D  // ::_items
  IL_0006: ldarg.1
  IL_0007: ldarg.2
  IL_0008: callvirt 0x0A000032  // System.Collections.ICollection::CopyTo
  IL_000D: ret
.end

.method 0x0600002D <>z__ReadOnlyArray`1::System.Collections.IList.get_Item
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00002D  // ::_items
  IL_0006: ldarg.1
  IL_0007: ldelem 0x1B000008
  IL_000C: box 0x1B000008
  IL_0011: ret
.end

.method 0x0600002E <>z__ReadOnlyArray`1::System.Collections.IList.set_Item
.header 0x2 8 0x0
  IL_0000: newobj 0x0A000034  // System.NotSupportedException::.ctor
  IL_0005: throw
.end

.method 0x0600002F <>z__ReadOnlyArray`1::System.Collections.IList.get_IsFixedSize
.header 0x2 8 0x0
  IL_0000: ldc.i4.1
  IL_0001: ret
.end

.method 0x06000033 <>z__ReadOnlyArray`1::System.Collections.IList.Contains
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00002D  // ::_items
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A00003A  // System.Collections.IList::Contains
  IL_000C: ret
.end

.method 0x06000034 <>z__ReadOnlyArray`1::System.Collections.IList.IndexOf
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00002D  // ::_items
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A00003B  // System.Collections.IList::IndexOf
  IL_000C: ret
.end

.method 0x06000038 <>z__ReadOnlyArray`1::System.Collections.Generic.IEnumerable<T>.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00002D  // ::_items
  IL_0006: callvirt 0x0A00003F  // ::GetEnumerator
  IL_000B: ret
.end

.method 0x0600003A <>z__ReadOnlyArray`1::System.Collections.Generic.IReadOnlyList<T>.get_Item
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00002D  // ::_items
  IL_0006: ldarg.1
  IL_0007: ldelem 0x1B000008
  IL_000C: ret
.end

.method 0x0600003F <>z__ReadOnlyArray`1::System.Collections.Generic.ICollection<T>.Contains
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00002D  // ::_items
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A000047  // ::Contains
  IL_000C: ret
.end

.method 0x06000040 <>z__ReadOnlyArray`1::System.Collections.Generic.ICollection<T>.CopyTo
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00002D  // ::_items
  IL_0006: ldarg.1
  IL_0007: ldarg.2
  IL_0008: callvirt 0x0A000048  // ::CopyTo
  IL_000D: ret
.end

.method 0x06000044 <>z__ReadOnlyArray`1::System.Collections.Generic.IList<T>.IndexOf
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00002D  // ::_items
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A00004C  // ::IndexOf
  IL_000C: ret
.end
