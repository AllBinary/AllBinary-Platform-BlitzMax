' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.configuration
' juses Exception ContextConfigurationInterface

Interface AdminConfigurationInterface
    Method write()
    Method getContextConfigurationInterface:ContextConfigurationInterface()
    Method setContextConfigurationInterface(contextConfigurationInterface_l:ContextConfigurationInterface)
End Interface

Type AdminConfigurationInterface_S
    Global jinst:AdminConfigurationInterface_S

    Function jc:AdminConfigurationInterface_S()
        If jinst = Null Then
            jinst = New AdminConfigurationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

