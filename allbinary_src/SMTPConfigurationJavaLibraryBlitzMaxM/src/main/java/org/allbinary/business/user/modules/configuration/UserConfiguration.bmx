' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.configuration
' juses UserConfigurationInterface UserEmailConfigurationInterface TimeCreated TimeLastModified UserEmailConfiguration EntryData HashMap

Type UserConfiguration Extends JObject Implements UserConfigurationInterface
    Field userEmailConfigurationInterface_UserConfiguration_t:UserEmailConfigurationInterface
    Field timeCreated_UserConfiguration_t:TimeCreated
    Field timeLastModified_UserConfiguration_t:TimeLastModified
    

    Method jinit_UserConfiguration:UserConfiguration()
        Self.userEmailConfigurationInterface_UserConfiguration_t = jcast_UserConfiguration_useremailconfigurationinterface(New UserEmailConfiguration.jinit_UserEmailConfiguration())
        Self.timeCreated_UserConfiguration_t = New TimeCreated.jinit_TimeCreated(0)
        Self.timeLastModified_UserConfiguration_t = New TimeLastModified.jinit_TimeLastModified(0)
        Return Self
    End Method
    

    Method jinit_UserConfiguration:UserConfiguration(hashMap_l:HashMap)
        Self.userEmailConfigurationInterface_UserConfiguration_t = jcast_UserConfiguration_useremailconfigurationinterface(New UserEmailConfiguration.jinit_UserEmailConfiguration(hashMap_l))
        Self.timeCreated_UserConfiguration_t = New TimeCreated.jinit_TimeCreated(String(hashMap_l.get(EntryData_S.getInstance().TIMECREATED)))
        Self.timeLastModified_UserConfiguration_t = New TimeLastModified.jinit_TimeLastModified(String(hashMap_l.get(EntryData_S.getInstance().LASTMODIFIED)))
        Return Self
    End Method
    

    Method getUserEmailConfigurationInterface:UserEmailConfigurationInterface()
        Return Self.userEmailConfigurationInterface_UserConfiguration_t
    End Method
    

    Method setUserEmailConfigurationInterface(userEmailConfigurationInterface_l:UserEmailConfigurationInterface)
        Self.userEmailConfigurationInterface_UserConfiguration_t = userEmailConfigurationInterface_l
    End Method
    

    Method getTimeCreated:TimeCreated()
        Return Self.timeCreated_UserConfiguration_t
    End Method
    

    Method getTimeLastModified:TimeLastModified()
        Return Self.timeLastModified_UserConfiguration_t
    End Method
    

    Method setTimeCreated(timeCreated_l:TimeCreated)
        Self.timeCreated_UserConfiguration_t = timeCreated_l
    End Method
    

    Method setTimeLastModified(timeLastModified_l:TimeLastModified)
        Self.timeLastModified_UserConfiguration_t = timeLastModified_l
    End Method
End Type

Type UserConfiguration_S
    Global jinst:UserConfiguration_S

    Function jc:UserConfiguration_S()
        If jinst = Null Then
            jinst = New UserConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_UserConfiguration_useremailconfigurationinterface:UserEmailConfigurationInterface(o:Object)
    Return UserEmailConfigurationInterface(o)
End Function

