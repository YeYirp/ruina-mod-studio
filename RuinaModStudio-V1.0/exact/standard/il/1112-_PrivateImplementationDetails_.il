
.method 0x06001BAC <PrivateImplementationDetails>::InlineArrayAsReadOnlySpan
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x2B000647  // System.Runtime.CompilerServices.Unsafe::AsRef
  IL_0006: call 0x2B000648  // System.Runtime.CompilerServices.Unsafe::As
  IL_000B: ldarg.1
  IL_000C: call 0x2B000649  // System.Runtime.InteropServices.MemoryMarshal::CreateReadOnlySpan
  IL_0011: ret
.end

.method 0x06001BAD <PrivateImplementationDetails>::InlineArrayElementRef
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x2B000648  // System.Runtime.CompilerServices.Unsafe::As
  IL_0006: ldarg.1
  IL_0007: call 0x2B00064A  // System.Runtime.CompilerServices.Unsafe::Add
  IL_000C: ret
.end
