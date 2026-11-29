' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user
' juses TableMappingInterface UserEmailConfigurationInterface StdUtil HashMap UserEmailConfigurationData Exception BasicArrayListD BasicArrayList

Type UserEmailConfigurationMapping Extends JObject Implements TableMappingInterface
    Field userEmailConfigurationInterface_UserEmailConfigurationMapping_t:UserEmailConfigurationInterface
    

    Method jinit_UserEmailConfigurationMapping:UserEmailConfigurationMapping(userEmailConfigurationInterface_l:UserEmailConfigurationInterface)
        Self.userEmailConfigurationInterface_UserEmailConfigurationMapping_t = userEmailConfigurationInterface_l
        Return Self
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Return hashMap_l
    End Method
    

    Method getKey:Object()
        Return UserEmailConfigurationData_S.jc().NAME
    End Method
    

    Method toVector:BasicArrayList()
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Return vector
    End Method
End Type

Type UserEmailConfigurationMapping_S
    Global jinst:UserEmailConfigurationMapping_S

    Function jc:UserEmailConfigurationMapping_S()
        If jinst = Null Then
            jinst = New UserEmailConfigurationMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

