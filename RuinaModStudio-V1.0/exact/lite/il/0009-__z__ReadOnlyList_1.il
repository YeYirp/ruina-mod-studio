
.method 0x06000047 <>z__ReadOnlyList`1::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0A00004F  // ::_items
  IL_000D: ret
.end

.method 0x06000048 <>z__ReadOnlyList`1::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00004F  // ::_items
  IL_0006: callvirt 0x0A00002E  // System.Collections.IEnumerable::GetEnumerator
  IL_000B: ret
.end

.method 0x06000049 <>z__ReadOnlyList`1::System.Collections.ICollection.get_Count
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00004F  // ::_items
  IL_0006: callvirt 0x0A000050  // ::get_Count
  IL_000B: ret
.end

.method 0x0600004C <>z__ReadOnlyList`1::System.Collections.ICollection.CopyTo
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00004F  // ::_items
  IL_0006: ldarg.1
  IL_0007: ldarg.2
  IL_0008: callvirt 0x0A000032  // System.Collections.ICollection::CopyTo
  IL_000D: ret
.end

.method 0x0600004D <>z__ReadOnlyList`1::System.Collections.IList.get_Item
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00004F  // ::_items
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A000051  // ::get_Item
  IL_000C: box 0x1B000008
  IL_0011: ret
.end

.method 0x06000053 <>z__ReadOnlyList`1::System.Collections.IList.Contains
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00004F  // ::_items
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A00003A  // System.Collections.IList::Contains
  IL_000C: ret
.end

.method 0x06000054 <>z__ReadOnlyList`1::System.Collections.IList.IndexOf
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00004F  // ::_items
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A00003B  // System.Collections.IList::IndexOf
  IL_000C: ret
.end

.method 0x06000058 <>z__ReadOnlyList`1::System.Collections.Generic.IEnumerable<T>.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00004F  // ::_items
  IL_0006: callvirt 0x0A00003F  // ::GetEnumerator
  IL_000B: ret
.end

.method 0x0600005A <>z__ReadOnlyList`1::System.Collections.Generic.IReadOnlyList<T>.get_Item
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00004F  // ::_items
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A000051  // ::get_Item
  IL_000C: ret
.end

.method 0x0600005F <>z__ReadOnlyList`1::System.Collections.Generic.ICollection<T>.Contains
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00004F  // ::_items
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A000052  // ::Contains
  IL_000C: ret
.end

.method 0x06000060 <>z__ReadOnlyList`1::System.Collections.Generic.ICollection<T>.CopyTo
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00004F  // ::_items
  IL_0006: ldarg.1
  IL_0007: ldarg.2
  IL_0008: callvirt 0x0A000053  // ::CopyTo
  IL_000D: ret
.end

.method 0x06000064 <>z__ReadOnlyList`1::System.Collections.Generic.IList<T>.IndexOf
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00004F  // ::_items
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A000054  // ::IndexOf
  IL_000C: ret
.end
