' Generated Code Do Not Modify
' package org.allbinary.logic.system.loader
' juses NativeLibraryHelperWrapper SecuredNativeLibraryInterface AbKeys AbeClientInformationInterface LicensingException

Type SecuredNativeLibraryHelperWrapper Extends NativeLibraryHelperWrapper
    Field securedNativeLibraryInterface_SecuredNativeLibraryHelperWrapper_t:SecuredNativeLibraryInterface
    

    Method jinit_SecuredNativeLibraryHelperWrapper:SecuredNativeLibraryHelperWrapper(securedNativeLibraryInterface_l:SecuredNativeLibraryInterface)
        Self.jinit_NativeLibraryHelperWrapper(securedNativeLibraryInterface_l.getLibraryName())
        Self.securedNativeLibraryInterface_SecuredNativeLibraryHelperWrapper_t = securedNativeLibraryInterface_l
        Return Self
    End Method
    

    Method unlock:Int(abeClientInformation:AbeClientInformationInterface)
        Return Self.securedNativeLibraryInterface_SecuredNativeLibraryHelperWrapper_t.unlock(AbKeys_S.getInstance().getKey(abeClientInformation, Self.securedNativeLibraryInterface_SecuredNativeLibraryHelperWrapper_t.getName()))
    End Method
End Type

Type SecuredNativeLibraryHelperWrapper_S
    Global jinst:SecuredNativeLibraryHelperWrapper_S

    Function jc:SecuredNativeLibraryHelperWrapper_S()
        If jinst = Null Then
            jinst = New SecuredNativeLibraryHelperWrapper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

