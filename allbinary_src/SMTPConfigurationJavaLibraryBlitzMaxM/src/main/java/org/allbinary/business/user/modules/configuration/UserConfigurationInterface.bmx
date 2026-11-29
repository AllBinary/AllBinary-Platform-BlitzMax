' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.configuration
' juses UserEmailConfigurationInterface TimeCreated TimeLastModified

Interface UserConfigurationInterface
    Method getUserEmailConfigurationInterface:UserEmailConfigurationInterface()
    Method setUserEmailConfigurationInterface(userEmailConfigurationInterface_l:UserEmailConfigurationInterface)
    Method getTimeCreated:TimeCreated()
    Method getTimeLastModified:TimeLastModified()
    Method setTimeCreated(timeCreated_l:TimeCreated)
    Method setTimeLastModified(timeLastModified_l:TimeLastModified)
End Interface

Type UserConfigurationInterface_S
    Global jinst:UserConfigurationInterface_S

    Function jc:UserConfigurationInterface_S()
        If jinst = Null Then
            jinst = New UserConfigurationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

