' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses AbeClientInformation StringMaker CommonSeps PartnerIdentifierFileUtil JInteger CommonStrings ABHashtable RegistrationConfiguration

Type MobileClientInformation Extends AbeClientInformation
    

    Method jinit_MobileClientInformation:MobileClientInformation(name:String, version:String, specialName:String, shortName:String)
        Self.jinit_AbeClientInformation(name, version, New StringMaker.jinit_StringMaker().append(specialName).append(CommonSeps_S.getInstance().SPACE).append(PartnerIdentifierFileUtil_S.getInstance().get()).toString(), shortName)
        Local string__l:String = Self.getSpecialName()
        Local number:String = (string__l)[(string__l).Length - 1..]
        If JInteger_S.getInteger(number) = Null Then
            Self.setHardSale(False)
        End If
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        If Self.isHardSale() Then
            Self.logUtil_t.putF("Use Hard Coded Selling", Self, commonStrings_l.CONSTRUCTOR)
        Else
            Self.logUtil_t.putF("Don't Use Hard Coded Selling", Self, commonStrings_l.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method toHashtable:ABHashtable()
        Local hashtable:ABHashtable = Super.toHashtable()
        Local registrationConfiguration_l:RegistrationConfiguration = RegistrationConfiguration_S.getInstance()
        hashtable.put(registrationConfiguration_l.NAME, registrationConfiguration_l.getRegistrationCode())
        Return hashtable
    End Method
End Type

Type MobileClientInformation_S
    Global jinst:MobileClientInformation_S
    Field DESC:String
    Field ANDROID_DESC:String

    Function jc:MobileClientInformation_S()
        If jinst = Null Then
            jinst = New MobileClientInformation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.DESC = "Mobile"
        Self.ANDROID_DESC = "Android" + MobileClientInformation_S.jc().DESC
    End Method
End Type

