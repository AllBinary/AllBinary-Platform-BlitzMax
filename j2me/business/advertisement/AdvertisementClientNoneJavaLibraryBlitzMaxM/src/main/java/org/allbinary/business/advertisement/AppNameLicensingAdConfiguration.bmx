' Generated Code Do Not Modify
' package org.allbinary.business.advertisement
' juses AdConfiguration StringUtil

Type AppNameLicensingAdConfiguration Extends AdConfiguration
    

    Method jinit_AppNameLicensingAdConfiguration:AppNameLicensingAdConfiguration()
        Self.jinit_AdConfiguration([Object(StringUtil_S.getInstance().EMPTY_STRING), Object(StringUtil_S.getInstance().EMPTY_STRING), Object(StringUtil_S.getInstance().EMPTY_STRING)])
        Return Self
    End Method
End Type

Type AppNameLicensingAdConfiguration_S
    Global jinst:AppNameLicensingAdConfiguration_S

    Function jc:AppNameLicensingAdConfiguration_S()
        If jinst = Null Then
            jinst = New AppNameLicensingAdConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

