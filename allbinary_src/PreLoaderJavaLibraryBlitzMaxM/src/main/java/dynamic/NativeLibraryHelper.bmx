' Generated Code Do Not Modify
' package dynamic
' juses JSystem

Type NativeLibraryHelper Extends JObject
    Field library_NativeLibraryHelper:String
    

    Method jinit_NativeLibraryHelper:NativeLibraryHelper(library:String)
        Self.library_NativeLibraryHelper = library
        Return Self
    End Method
    

    Method load()
        JSystem_S.loadLibrary(Self.library_NativeLibraryHelper)
    End Method
End Type

Type NativeLibraryHelper_S
    Global jinst:NativeLibraryHelper_S

    Function jc:NativeLibraryHelper_S()
        If jinst = Null Then
            jinst = New NativeLibraryHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

