' Generated Code Do Not Modify
' package org.allbinary.input.automation.module
' juses JPanel HelpSet RunnableInterface Exception

Type InputAutomationModuleFactoryInterface Extends JObject

    Method jinit_InputAutomationModuleFactoryInterface:InputAutomationModuleFactoryInterface()
        Return Self
    End Method
    

    Method getName:String()
        Return ""
    End Method
    

    Method getConfigurationJPanel:JPanel()
        Return Null
    End Method
    

    Method getHelpSet:HelpSet()
        Return Null
    End Method
    

    Method getInstance:RunnableInterface()
        Return Null
    End Method
End Type

Type InputAutomationModuleFactoryInterface_S
    Global jinst:InputAutomationModuleFactoryInterface_S

    Function jc:InputAutomationModuleFactoryInterface_S()
        If jinst = Null Then
            jinst = New InputAutomationModuleFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

