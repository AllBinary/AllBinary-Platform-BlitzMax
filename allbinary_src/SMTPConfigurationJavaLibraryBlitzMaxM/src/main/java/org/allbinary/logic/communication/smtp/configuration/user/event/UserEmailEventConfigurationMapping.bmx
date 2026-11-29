' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user.event
' juses TableMappingInterface UserEmailEventConfigurationInterface StdUtil HashMap UserEmailEventConfigurationData Exception BasicArrayListD BasicArrayList

Type UserEmailEventConfigurationMapping Extends JObject Implements TableMappingInterface
    Field userEmailEventConfigurationInterface_UserEmailEventConfigurationMapping_t:UserEmailEventConfigurationInterface
    

    Method jinit_UserEmailEventConfigurationMapping:UserEmailEventConfigurationMapping(userEmailEventConfigurationInterface_l:UserEmailEventConfigurationInterface)
        Self.userEmailEventConfigurationInterface_UserEmailEventConfigurationMapping_t = userEmailEventConfigurationInterface_l
        Return Self
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(UserEmailEventConfigurationData_S.jc().NAME, Self.userEmailEventConfigurationInterface_UserEmailEventConfigurationMapping_t.getName())
        hashMap_l.put(UserEmailEventConfigurationData_S.jc().LISTENER_CLASSPATH, Self.userEmailEventConfigurationInterface_UserEmailEventConfigurationMapping_t.getEventListenerClassPath())
        Return hashMap_l
    End Method
    

    Method getKey:Object()
        Return UserEmailEventConfigurationData_S.jc().NAME
    End Method
    

    Method toVector:BasicArrayList()
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        vector.add(Self.userEmailEventConfigurationInterface_UserEmailEventConfigurationMapping_t.getName())
        vector.add(Self.userEmailEventConfigurationInterface_UserEmailEventConfigurationMapping_t.getEventListenerClassPath())
        Return vector
    End Method
End Type

Type UserEmailEventConfigurationMapping_S
    Global jinst:UserEmailEventConfigurationMapping_S

    Function jc:UserEmailEventConfigurationMapping_S()
        If jinst = Null Then
            jinst = New UserEmailEventConfigurationMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

