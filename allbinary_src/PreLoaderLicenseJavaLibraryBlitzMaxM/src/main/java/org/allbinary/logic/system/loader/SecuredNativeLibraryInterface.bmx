' Generated Code Do Not Modify
' package org.allbinary.logic.system.loader
' juses Exception

Interface SecuredNativeLibraryInterface
    Method load()
    Method unload()
    Method unlock:Int(key:String)
    Method getLibraryName:String()
    Method getName:String()
End Interface

Type SecuredNativeLibraryInterface_S
    Global jinst:SecuredNativeLibraryInterface_S

    Function jc:SecuredNativeLibraryInterface_S()
        If jinst = Null Then
            jinst = New SecuredNativeLibraryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

