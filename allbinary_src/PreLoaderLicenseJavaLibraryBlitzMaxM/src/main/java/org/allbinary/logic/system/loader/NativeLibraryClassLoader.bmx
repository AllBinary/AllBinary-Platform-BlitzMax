' Generated Code Do Not Modify
' package org.allbinary.logic.system.loader
' juses ClassLoader

Type NativeLibraryClassLoader Extends ClassLoader
    Field message_NativeLibraryClassLoader:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NativeLibraryClassLoader()
        Self.message_NativeLibraryClassLoader = "This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries"
    End Method
    

    Method jinit_NativeLibraryClassLoader:NativeLibraryClassLoader(parent:ClassLoader)
        Self.jinit_ClassLoader(parent)
        Self.jfields_NativeLibraryClassLoader()
        Return Self
    End Method
End Type

Type NativeLibraryClassLoader_S
    Global jinst:NativeLibraryClassLoader_S

    Function jc:NativeLibraryClassLoader_S()
        If jinst = Null Then
            jinst = New NativeLibraryClassLoader_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

