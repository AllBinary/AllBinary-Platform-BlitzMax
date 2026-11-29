' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.server
' juses TableMappingInterface EmailServerConfigurationInterface StdUtil HashMap EmailServerConfigurationData Exception BasicArrayListD BasicArrayList

Type EmailServerConfigurationMapping Extends JObject Implements TableMappingInterface
    Field emailServerConfigurationInterface_EmailServerConfigurationMapping_t:EmailServerConfigurationInterface
    

    Method jinit_EmailServerConfigurationMapping:EmailServerConfigurationMapping(emailServerConfigurationInterface_l:EmailServerConfigurationInterface)
        Self.emailServerConfigurationInterface_EmailServerConfigurationMapping_t = emailServerConfigurationInterface_l
        Return Self
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(EmailServerConfigurationData_S.jc().SERVER, Self.emailServerConfigurationInterface_EmailServerConfigurationMapping_t.getSmtpServer())
        hashMap_l.put(EmailServerConfigurationData_S.jc().ACCOUNT, Self.emailServerConfigurationInterface_EmailServerConfigurationMapping_t.getAccountName())
        hashMap_l.put(EmailServerConfigurationData_S.jc().PASSWORD, Self.emailServerConfigurationInterface_EmailServerConfigurationMapping_t.getPassword())
        Return hashMap_l
    End Method
    

    Method getKey:Object()
        Return EmailServerConfigurationData_S.jc().NAME
    End Method
    

    Method toVector:BasicArrayList()
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        vector.add(Self.emailServerConfigurationInterface_EmailServerConfigurationMapping_t.getSmtpServer())
        Return vector
    End Method
End Type

Type EmailServerConfigurationMapping_S
    Global jinst:EmailServerConfigurationMapping_S

    Function jc:EmailServerConfigurationMapping_S()
        If jinst = Null Then
            jinst = New EmailServerConfigurationMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

