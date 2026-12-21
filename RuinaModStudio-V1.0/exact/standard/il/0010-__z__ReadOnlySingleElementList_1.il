
.method 0x06000067 <>z__ReadOnlySingleElementList`1::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0A000055  // ::_item
  IL_000D: ret
.end

.method 0x06000068 <>z__ReadOnlySingleElementList`1::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000055  // ::_item
  IL_0006: newobj 0x0A000056  // ::.ctor
  IL_000B: ret
.end

.method 0x0600006C <>z__ReadOnlySingleElementList`1::System.Collections.ICollection.CopyTo
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x0A000055  // ::_item
  IL_0007: box 0x1B000008
  IL_000C: ldarg.2
  IL_000D: callvirt 0x0A000057  // System.Array::SetValue
  IL_0012: ret
.end

.method 0x0600006D <>z__ReadOnlySingleElementList`1::System.Collections.IList.get_Item
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: brfalse.s IL_0009
  IL_0003: newobj 0x0A000058  // System.IndexOutOfRangeException::.ctor
  IL_0008: throw
  IL_0009: ldarg.0
  IL_000A: ldfld 0x0A000055  // ::_item
  IL_000F: box 0x1B000008
  IL_0014: ret
.end

.method 0x06000073 <>z__ReadOnlySingleElementList`1::System.Collections.IList.Contains
.header 0x2 8 0x0
  IL_0000: call 0x0A00000A  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: ldfld 0x0A000055  // ::_item
  IL_000B: ldarg.1
  IL_000C: unbox.any 0x1B000008
  IL_0011: callvirt 0x0A00000B  // ::Equals
  IL_0016: ret
.end

.method 0x06000074 <>z__ReadOnlySingleElementList`1::System.Collections.IList.IndexOf
.header 0x2 8 0x0
  IL_0000: call 0x0A00000A  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: ldfld 0x0A000055  // ::_item
  IL_000B: ldarg.1
  IL_000C: unbox.any 0x1B000008
  IL_0011: callvirt 0x0A00000B  // ::Equals
  IL_0016: brtrue.s IL_001A
  IL_0018: ldc.i4.m1
  IL_0019: ret
  IL_001A: ldc.i4.0
  IL_001B: ret
.end

.method 0x0600007A <>z__ReadOnlySingleElementList`1::System.Collections.Generic.IReadOnlyList<T>.get_Item
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: brfalse.s IL_0009
  IL_0003: newobj 0x0A000058  // System.IndexOutOfRangeException::.ctor
  IL_0008: throw
  IL_0009: ldarg.0
  IL_000A: ldfld 0x0A000055  // ::_item
  IL_000F: ret
.end

.method 0x0600007F <>z__ReadOnlySingleElementList`1::System.Collections.Generic.ICollection<T>.Contains
.header 0x2 8 0x0
  IL_0000: call 0x0A00000A  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: ldfld 0x0A000055  // ::_item
  IL_000B: ldarg.1
  IL_000C: callvirt 0x0A00000B  // ::Equals
  IL_0011: ret
.end

.method 0x06000080 <>z__ReadOnlySingleElementList`1::System.Collections.Generic.ICollection<T>.CopyTo
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.2
  IL_0002: ldarg.0
  IL_0003: ldfld 0x0A000055  // ::_item
  IL_0008: stelem 0x1B000008
  IL_000D: ret
.end

.method 0x06000084 <>z__ReadOnlySingleElementList`1::System.Collections.Generic.IList<T>.IndexOf
.header 0x2 8 0x0
  IL_0000: call 0x0A00000A  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: ldfld 0x0A000055  // ::_item
  IL_000B: ldarg.1
  IL_000C: callvirt 0x0A00000B  // ::Equals
  IL_0011: brtrue.s IL_0015
  IL_0013: ldc.i4.m1
  IL_0014: ret
  IL_0015: ldc.i4.0
  IL_0016: ret
.end

.method 0x06000087 Enumerator::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0A000059  // ::_item
  IL_000D: ret
.end

.method 0x06000088 Enumerator::System.Collections.IEnumerator.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000059  // ::_item
  IL_0006: box 0x1B000008
  IL_000B: ret
.end

.method 0x06000089 Enumerator::System.Collections.Generic.IEnumerator<T>.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000059  // ::_item
  IL_0006: ret
.end

.method 0x0600008A Enumerator::System.Collections.IEnumerator.MoveNext
.header 0x3013 3 0x1100000a
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00005C  // ::_moveNextCalled
  IL_0006: brtrue.s IL_0013
  IL_0008: ldarg.0
  IL_0009: ldc.i4.1
  IL_000A: dup
  IL_000B: stloc.0
  IL_000C: stfld 0x0A00005C  // ::_moveNextCalled
  IL_0011: ldloc.0
  IL_0012: ret
  IL_0013: ldc.i4.0
  IL_0014: ret
.end

.method 0x0600008B Enumerator::System.Collections.IEnumerator.Reset
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.0
  IL_0002: stfld 0x0A00005C  // ::_moveNextCalled
  IL_0007: ret
.end

.method 0x0600008C Enumerator::System.IDisposable.Dispose
.header 0x2 8 0x0
  IL_0000: ret
.end
