' Generated Code Do Not Modify
' package org.allbinary.business.context.configuration
' juses EmailServerConfigurationInterface

Interface ContextConfigurationInterface
    Method getEmailServerConfigurationInterface:EmailServerConfigurationInterface()
    Method setEmailServerConfigurationInterface(emailServerConfigurationInterface_l:EmailServerConfigurationInterface)
End Interface

Type ContextConfigurationInterface_S
    Global jinst:ContextConfigurationInterface_S

    Function jc:ContextConfigurationInterface_S()
        If jinst = Null Then
            jinst = New ContextConfigurationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

