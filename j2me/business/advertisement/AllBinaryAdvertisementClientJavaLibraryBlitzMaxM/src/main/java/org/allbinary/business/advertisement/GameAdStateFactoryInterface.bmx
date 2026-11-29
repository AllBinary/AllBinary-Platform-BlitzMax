' Generated Code Do Not Modify
' package org.allbinary.business.advertisement
' juses GameAdStateBase SoftwareInformation Exception

Interface GameAdStateFactoryInterface
    Method getInstanceForApp:GameAdStateBase(softwareInformation_l:SoftwareInformation)
End Interface

Type GameAdStateFactoryInterface_S
    Global jinst:GameAdStateFactoryInterface_S

    Function jc:GameAdStateFactoryInterface_S()
        If jinst = Null Then
            jinst = New GameAdStateFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

