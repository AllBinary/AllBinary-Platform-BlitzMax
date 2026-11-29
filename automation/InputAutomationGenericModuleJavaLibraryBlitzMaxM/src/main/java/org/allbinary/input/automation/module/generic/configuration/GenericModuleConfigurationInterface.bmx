' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration
' juses GenericProfile

Interface GenericModuleConfigurationInterface
    Method getSelectedGenericProfile:GenericProfile()
    Method setSelectedGenericProfile(selectedGenericProfile:GenericProfile)
End Interface

Type GenericModuleConfigurationInterface_S
    Global jinst:GenericModuleConfigurationInterface_S

    Function jc:GenericModuleConfigurationInterface_S()
        If jinst = Null Then
            jinst = New GenericModuleConfigurationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

