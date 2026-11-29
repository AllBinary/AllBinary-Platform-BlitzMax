' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing.registration
' juses CommonStrings PreLogUtil CommonLabels RegistrationConfiguration ABHashtable SpecialMessageUtil XmlRpcRemoteLicenseRegistrationClient Exception AbeClientInformationInterface

Type LicenseRegistrationUtil Extends JObject
    

    Method jinit_LicenseRegistrationUtil:LicenseRegistrationUtil()
        Return Self
    End Method
End Type

Type LicenseRegistrationUtil_S
    Global jinst:LicenseRegistrationUtil_S

    Function jc:LicenseRegistrationUtil_S()
        If jinst = Null Then
            jinst = New LicenseRegistrationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function process(abeClientInformation:AbeClientInformationInterface, registrationId:String)
        Try
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            PreLogUtil_S.put(CommonLabels_S.getInstance().START_LABEL + "License Registration", "LicenseRegistrationUtil", commonStrings_l.PROCESS)
            Local registrationConfiguration_l:RegistrationConfiguration = RegistrationConfiguration_S.getInstance()
            registrationConfiguration_l.setRegistrationCode(registrationId)
            registrationConfiguration_l.write()
            Local hashtable:ABHashtable = abeClientInformation.toHashtable()
            hashtable.put(RegistrationConfiguration_S.getInstance().NAME, registrationId)
            hashtable.put("message", SpecialMessageUtil_S.getInstance().get())
            New XmlRpcRemoteLicenseRegistrationClient.jinit_XmlRpcRemoteLicenseRegistrationClient(abeClientInformation).get(hashtable)
        Catch e:Exception
            PreLogUtil_S.putOE("License Registration Exception", "LicenseRegistrationUtil", "License Registration", e)
        End Try
    End Function
End Type

