' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user.event
' juses TableMappingInterface UserEmailEventsConfigurationInterface StdUtil HashMap UserEmailEventsConfigurationData Exception BasicArrayListD BasicArrayList

Type UserEmailEventsConfigurationMapping Extends JObject Implements TableMappingInterface
    Field userEmailEventsConfigurationInterface_UserEmailEventsConfigurationMapping_t:UserEmailEventsConfigurationInterface
    

    Method jinit_UserEmailEventsConfigurationMapping:UserEmailEventsConfigurationMapping(userEmailEventsConfigurationInterface_l:UserEmailEventsConfigurationInterface)
        Self.userEmailEventsConfigurationInterface_UserEmailEventsConfigurationMapping_t = userEmailEventsConfigurationInterface_l
        Return Self
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Return hashMap_l
    End Method
    

    Method getKey:Object()
        Return UserEmailEventsConfigurationData_S.jc().NAME
    End Method
    

    Method toVector:BasicArrayList()
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Return vector
    End Method
End Type

Type UserEmailEventsConfigurationMapping_S
    Global jinst:UserEmailEventsConfigurationMapping_S

    Function jc:UserEmailEventsConfigurationMapping_S()
        If jinst = Null Then
            jinst = New UserEmailEventsConfigurationMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

