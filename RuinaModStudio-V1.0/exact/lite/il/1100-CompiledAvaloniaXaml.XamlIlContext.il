
.method 0x06001B67 Context`1::Avalonia.Markup.Xaml.IRootObjectProvider.get_RootObject
.header 0x3013 2 0x11000588
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000D1E  // ::RootObject
  IL_0006: box 0x1B000008
  IL_000B: brfalse IL_001C
  IL_0010: ldarg.0
  IL_0011: ldfld 0x0A000D1E  // ::RootObject
  IL_0016: box 0x1B000008
  IL_001B: ret
  IL_001C: ldarg.0
  IL_001D: ldfld 0x0A000D1F  // ::_sp
  IL_0022: brfalse IL_004F
  IL_0027: ldarg.0
  IL_0028: ldfld 0x0A000D1F  // ::_sp
  IL_002D: ldtoken 0x01000057  // Avalonia.Markup.Xaml.IRootObjectProvider
  IL_0032: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0037: callvirt 0x0A0000B1  // System.IServiceProvider::GetService
  IL_003C: castclass 0x01000057  // Avalonia.Markup.Xaml.IRootObjectProvider
  IL_0041: stloc.0
  IL_0042: ldloc.0
  IL_0043: brfalse IL_004F
  IL_0048: ldloc.0
  IL_0049: callvirt 0x0A0000B2  // Avalonia.Markup.Xaml.IRootObjectProvider::get_RootObject
  IL_004E: ret
  IL_004F: ldnull
  IL_0050: ret
.end

.method 0x06001B68 Context`1::Avalonia.Markup.Xaml.IRootObjectProvider.get_IntermediateRootObject
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000D20  // ::IntermediateRoot
  IL_0006: ret
.end

.method 0x06001B69 Context`1::Avalonia.Markup.Xaml.XamlIl.Runtime.IAvaloniaXamlIlParentStackProvider.get_Parents
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000D22  // ::_parentStackEnumerable
  IL_0006: ret
.end

.method 0x06001B6A Context`1::System.ComponentModel.ITypeDescriptorContext.get_Container
.header 0x3013 1 0x0
  IL_0000: ldnull
  IL_0001: ret
.end

.method 0x06001B6B Context`1::System.ComponentModel.ITypeDescriptorContext.get_Instance
.header 0x3013 1 0x0
  IL_0000: ldnull
  IL_0001: ret
.end

.method 0x06001B6C Context`1::System.ComponentModel.ITypeDescriptorContext.get_PropertyDescriptor
.header 0x3013 1 0x0
  IL_0000: ldnull
  IL_0001: ret
.end

.method 0x06001B6D Context`1::System.ComponentModel.ITypeDescriptorContext.OnComponentChanging
.header 0x3013 1 0x0
  IL_0000: newobj 0x0A000034  // System.NotSupportedException::.ctor
  IL_0005: throw
.end

.method 0x06001B6E Context`1::System.ComponentModel.ITypeDescriptorContext.OnComponentChanged
.header 0x3013 1 0x0
  IL_0000: newobj 0x0A000034  // System.NotSupportedException::.ctor
  IL_0005: throw
.end

.method 0x06001B6F Context`1::Avalonia.Markup.Xaml.IProvideValueTarget.get_TargetObject
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000D29  // ::ProvideTargetObject
  IL_0006: ret
.end

.method 0x06001B70 Context`1::Avalonia.Markup.Xaml.IProvideValueTarget.get_TargetProperty
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000D2B  // ::ProvideTargetProperty
  IL_0006: ret
.end

.method 0x06001B71 Context`1::get_BaseUri
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000D2D  // ::_baseUri
  IL_0006: ret
.end

.method 0x06001B72 Context`1::set_BaseUri
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0A000D2D  // ::_baseUri
  IL_0007: ret
.end

.method 0x06001B73 Context`1::GetService
.header 0x3013 2 0x11000589
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000D2E  // ::_innerSp
  IL_0006: brfalse IL_0020
  IL_000B: ldarg.0
  IL_000C: ldfld 0x0A000D2E  // ::_innerSp
  IL_0011: ldarg.1
  IL_0012: callvirt 0x0A0000B1  // System.IServiceProvider::GetService
  IL_0017: stloc.0
  IL_0018: ldloc.0
  IL_0019: brfalse IL_0020
  IL_001E: ldloc.0
  IL_001F: ret
  IL_0020: ldtoken 0x01000057  // Avalonia.Markup.Xaml.IRootObjectProvider
  IL_0025: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_002A: ldarg.1
  IL_002B: callvirt 0x0A000D2F  // System.Type::Equals
  IL_0030: brfalse IL_0037
  IL_0035: ldarg.0
  IL_0036: ret
  IL_0037: ldtoken 0x01000224  // Avalonia.Markup.Xaml.XamlIl.Runtime.IAvaloniaXamlIlParentStackProvider
  IL_003C: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0041: ldarg.1
  IL_0042: callvirt 0x0A000D2F  // System.Type::Equals
  IL_0047: brfalse IL_004E
  IL_004C: ldarg.0
  IL_004D: ret
  IL_004E: ldtoken 0x01000225  // System.ComponentModel.ITypeDescriptorContext
  IL_0053: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0058: ldarg.1
  IL_0059: callvirt 0x0A000D2F  // System.Type::Equals
  IL_005E: brfalse IL_0065
  IL_0063: ldarg.0
  IL_0064: ret
  IL_0065: ldtoken 0x01000226  // Avalonia.Markup.Xaml.IProvideValueTarget
  IL_006A: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_006F: ldarg.1
  IL_0070: callvirt 0x0A000D2F  // System.Type::Equals
  IL_0075: brfalse IL_007C
  IL_007A: ldarg.0
  IL_007B: ret
  IL_007C: ldtoken 0x010000F9  // Avalonia.Markup.Xaml.IUriContext
  IL_0081: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0086: ldarg.1
  IL_0087: callvirt 0x0A000D2F  // System.Type::Equals
  IL_008C: brfalse IL_0093
  IL_0091: ldarg.0
  IL_0092: ret
  IL_0093: ldarg.0
  IL_0094: ldfld 0x0A000D30  // ::_staticProviders
  IL_0099: brfalse IL_00D2
  IL_009E: ldc.i4.0
  IL_009F: stloc.1
  IL_00A0: ldloc.1
  IL_00A1: ldarg.0
  IL_00A2: ldfld 0x0A000D30  // ::_staticProviders
  IL_00A7: ldlen
  IL_00A8: bge IL_00D2
  IL_00AD: ldarg.0
  IL_00AE: ldfld 0x0A000D30  // ::_staticProviders
  IL_00B3: ldloc.1
  IL_00B4: ldelem.ref
  IL_00B5: stloc.2
  IL_00B6: ldarg.1
  IL_00B7: ldloc.2
  IL_00B8: callvirt 0x0A000D31  // System.Object::GetType
  IL_00BD: callvirt 0x0A000D32  // System.Type::IsAssignableFrom
  IL_00C2: brfalse IL_00C9
  IL_00C7: ldloc.2
  IL_00C8: ret
  IL_00C9: ldloc.1
  IL_00CA: ldc.i4.1
  IL_00CB: add
  IL_00CC: stloc.1
  IL_00CD: br IL_00A0
  IL_00D2: ldarg.0
  IL_00D3: ldfld 0x0A000D1F  // ::_sp
  IL_00D8: brfalse IL_00EA
  IL_00DD: ldarg.0
  IL_00DE: ldfld 0x0A000D1F  // ::_sp
  IL_00E3: ldarg.1
  IL_00E4: callvirt 0x0A0000B1  // System.IServiceProvider::GetService
  IL_00E9: ret
  IL_00EA: ldnull
  IL_00EB: ret
.end

.method 0x06001B74 Context`1::.ctor
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0A000D1F  // ::_sp
  IL_000D: ldarg.0
  IL_000E: ldarg.2
  IL_000F: stfld 0x0A000D30  // ::_staticProviders
  IL_0014: ldarg.3
  IL_0015: brfalse IL_0026
  IL_001A: ldarg.0
  IL_001B: ldarg.3
  IL_001C: newobj 0x0A000736  // System.Uri::.ctor
  IL_0021: stfld 0x0A000D2D  // ::_baseUri
  IL_0026: ldarg.0
  IL_0027: newobj 0x0A000D33  // ::.ctor
  IL_002C: stfld 0x0A000D34  // ::ParentsStack
  IL_0031: ldarg.0
  IL_0032: ldarg.0
  IL_0033: ldfld 0x0A000D34  // ::ParentsStack
  IL_0038: ldarg.0
  IL_0039: ldfld 0x0A000D1F  // ::_sp
  IL_003E: newobj 0x06001B79  // ParentStackEnumerable::.ctor
  IL_0043: stfld 0x0A000D22  // ::_parentStackEnumerable
  IL_0048: ldarg.0
  IL_0049: ldarg.1
  IL_004A: ldtoken 0x01000053  // Avalonia.Controls.INameScope
  IL_004F: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0054: callvirt 0x0A0000B1  // System.IServiceProvider::GetService
  IL_0059: stfld 0x0A000D35  // ::AvaloniaNameScope
  IL_005E: ldarg.0
  IL_005F: ldarg.0
  IL_0060: call 0x0A000D36  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::CreateInnerServiceProviderV1
  IL_0065: stfld 0x0A000D2E  // ::_innerSp
  IL_006A: ret
.end

.method 0x06001B75 Context`1::get_DirectParentsStack
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000D34  // ::ParentsStack
  IL_0006: castclass 0x1B000432
  IL_000B: ret
.end

.method 0x06001B76 Context`1::get_ParentProvider
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000D1F  // ::_sp
  IL_0006: ldtoken 0x01000224  // Avalonia.Markup.Xaml.XamlIl.Runtime.IAvaloniaXamlIlParentStackProvider
  IL_000B: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0010: callvirt 0x0A0000B1  // System.IServiceProvider::GetService
  IL_0015: call 0x0A000D38  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::AsEagerParentStackProvider
  IL_001A: ret
.end

.method 0x06001B77 Context`1::PushParent
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000D34  // ::ParentsStack
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A000D3A  // ::Add
  IL_000C: ldarg.0
  IL_000D: ldarg.1
  IL_000E: stfld 0x0A000D29  // ::ProvideTargetObject
  IL_0013: ret
.end

.method 0x06001B78 Context`1::PopParent
.header 0x3013 4 0x11000020
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000D34  // ::ParentsStack
  IL_0006: callvirt 0x0A000D3B  // ::get_Count
  IL_000B: ldc.i4.1
  IL_000C: sub
  IL_000D: stloc.0
  IL_000E: ldarg.0
  IL_000F: ldfld 0x0A000D34  // ::ParentsStack
  IL_0014: ldloc.0
  IL_0015: callvirt 0x0A000D3C  // ::RemoveAt
  IL_001A: ldarg.0
  IL_001B: ldloc.0
  IL_001C: brfalse IL_0034
  IL_0021: ldarg.0
  IL_0022: ldfld 0x0A000D34  // ::ParentsStack
  IL_0027: ldloc.0
  IL_0028: ldc.i4.1
  IL_0029: sub
  IL_002A: callvirt 0x0A000D3D  // ::get_Item
  IL_002F: br IL_0035
  IL_0034: ldnull
  IL_0035: stfld 0x0A000D29  // ::ProvideTargetObject
  IL_003A: ret
.end

.method 0x06001B79 ParentStackEnumerable::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0400170D  // ParentStackEnumerable::_parentList
  IL_000D: ldarg.0
  IL_000E: ldarg.2
  IL_000F: stfld 0x0400170E  // ParentStackEnumerable::_parentSP
  IL_0014: ret
.end

.method 0x06001B7A ParentStackEnumerable::GetEnumerator
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400170D  // ParentStackEnumerable::_parentList
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400170E  // ParentStackEnumerable::_parentSP
  IL_000C: newobj 0x06001B7C  // Enumerator::.ctor
  IL_0011: ret
.end

.method 0x06001B7B ParentStackEnumerable::System.Collections.IEnumerable.GetEnumerator
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06001B7A  // ParentStackEnumerable::GetEnumerator
  IL_0006: ret
.end

.method 0x06001B7C Enumerator::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x04001710  // Enumerator::_parentList
  IL_000D: ldarg.0
  IL_000E: ldarg.2
  IL_000F: stfld 0x04001711  // Enumerator::_parentSP
  IL_0014: ret
.end

.method 0x06001B7D Enumerator::get_Current
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001714  // Enumerator::_current
  IL_0006: ret
.end

.method 0x06001B7E Enumerator::System.Collections.Generic.IEnumerator`1<System.Object>.Reset
.header 0x3013 1 0x0
  IL_0000: newobj 0x0A000034  // System.NotSupportedException::.ctor
  IL_0005: throw
.end

.method 0x06001B7F Enumerator::System.IDisposable.Dispose
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001715  // Enumerator::_parentEnumerator
  IL_0006: brfalse IL_0016
  IL_000B: ldarg.0
  IL_000C: ldfld 0x04001715  // Enumerator::_parentEnumerator
  IL_0011: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0016: ret
.end

.method 0x06001B80 Enumerator::System.Collections.Generic.IEnumerator`1<System.Object>.MoveNext
.header 0x3013 3 0x1100058a
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400170F  // Enumerator::_state
  IL_0006: ldc.i4.0
  IL_0007: beq IL_0026
  IL_000C: ldarg.0
  IL_000D: ldfld 0x0400170F  // Enumerator::_state
  IL_0012: ldc.i4.1
  IL_0013: beq IL_0051
  IL_0018: ldarg.0
  IL_0019: ldfld 0x0400170F  // Enumerator::_state
  IL_001E: ldc.i4.2
  IL_001F: beq IL_00C8
  IL_0024: ldc.i4.0
  IL_0025: ret
  IL_0026: ldarg.0
  IL_0027: dup
  IL_0028: dup
  IL_0029: ldfld 0x04001710  // Enumerator::_parentList
  IL_002E: stfld 0x04001712  // Enumerator::_list
  IL_0033: ldarg.0
  IL_0034: ldfld 0x04001712  // Enumerator::_list
  IL_0039: callvirt 0x0A000D3B  // ::get_Count
  IL_003E: ldc.i4.1
  IL_003F: sub
  IL_0040: stfld 0x04001713  // Enumerator::_listIndex
  IL_0045: ldarg.0
  IL_0046: ldc.i4.1
  IL_0047: stfld 0x0400170F  // Enumerator::_state
  IL_004C: br IL_0051
  IL_0051: ldarg.0
  IL_0052: ldfld 0x04001713  // Enumerator::_listIndex
  IL_0057: ldc.i4.0
  IL_0058: blt IL_0084
  IL_005D: ldarg.0
  IL_005E: ldarg.0
  IL_005F: ldfld 0x04001712  // Enumerator::_list
  IL_0064: ldarg.0
  IL_0065: ldfld 0x04001713  // Enumerator::_listIndex
  IL_006A: callvirt 0x0A000D3D  // ::get_Item
  IL_006F: stfld 0x04001714  // Enumerator::_current
  IL_0074: ldarg.0
  IL_0075: ldarg.0
  IL_0076: ldfld 0x04001713  // Enumerator::_listIndex
  IL_007B: ldc.i4.1
  IL_007C: sub
  IL_007D: stfld 0x04001713  // Enumerator::_listIndex
  IL_0082: ldc.i4.1
  IL_0083: ret
  IL_0084: ldarg.0
  IL_0085: ldfld 0x04001711  // Enumerator::_parentSP
  IL_008A: brfalse IL_00EB
  IL_008F: ldarg.0
  IL_0090: ldfld 0x04001711  // Enumerator::_parentSP
  IL_0095: ldtoken 0x01000224  // Avalonia.Markup.Xaml.XamlIl.Runtime.IAvaloniaXamlIlParentStackProvider
  IL_009A: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_009F: callvirt 0x0A0000B1  // System.IServiceProvider::GetService
  IL_00A4: castclass 0x01000224  // Avalonia.Markup.Xaml.XamlIl.Runtime.IAvaloniaXamlIlParentStackProvider
  IL_00A9: dup
  IL_00AA: stloc.0
  IL_00AB: brfalse IL_00EB
  IL_00B0: ldarg.0
  IL_00B1: ldloc.0
  IL_00B2: callvirt 0x0A000D23  // Avalonia.Markup.Xaml.XamlIl.Runtime.IAvaloniaXamlIlParentStackProvider::get_Parents
  IL_00B7: callvirt 0x0A000D3E  // ::GetEnumerator
  IL_00BC: stfld 0x04001715  // Enumerator::_parentEnumerator
  IL_00C1: ldarg.0
  IL_00C2: ldc.i4.2
  IL_00C3: stfld 0x0400170F  // Enumerator::_state
  IL_00C8: ldarg.0
  IL_00C9: ldfld 0x04001715  // Enumerator::_parentEnumerator
  IL_00CE: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_00D3: brfalse IL_00EB
  IL_00D8: ldarg.0
  IL_00D9: ldarg.0
  IL_00DA: ldfld 0x04001715  // Enumerator::_parentEnumerator
  IL_00DF: callvirt 0x0A000D3F  // ::get_Current
  IL_00E4: stfld 0x04001714  // Enumerator::_current
  IL_00E9: ldc.i4.1
  IL_00EA: ret
  IL_00EB: ldarg.0
  IL_00EC: ldc.i4.3
  IL_00ED: stfld 0x0400170F  // Enumerator::_state
  IL_00F2: ldc.i4.0
  IL_00F3: ret
.end
