' Generated Code Do Not Modify
' package org.allbinary.input.automation.module
' juses InputAutomationModuleFactoryInterface JPanel HelpSet URL JavaHelpUtil

Type AbstractInputAutomationFactory Extends InputAutomationModuleFactoryInterface
    Field name_AbstractInputAutomationFactory:String
    Field jPanel_AbstractInputAutomationFactory_t:JPanel
    Field helpSet_AbstractInputAutomationFactory_t:HelpSet
    

    Method jinit_AbstractInputAutomationFactory:AbstractInputAutomationFactory(name:String, jPanel_l:JPanel, helpSet_l:HelpSet)
        Self.jinit_InputAutomationModuleFactoryInterface()
        Self.name_AbstractInputAutomationFactory = name
        Self.jPanel_AbstractInputAutomationFactory_t = jPanel_l
        Self.helpSet_AbstractInputAutomationFactory_t = helpSet_l
        Return Self
    End Method
    

    Method jinit_AbstractInputAutomationFactory:AbstractInputAutomationFactory(name:String, jPanel_l:JPanel)
        Self.jinit_InputAutomationModuleFactoryInterface()
        Self.name_AbstractInputAutomationFactory = name
        Self.jPanel_AbstractInputAutomationFactory_t = jPanel_l
        Local url_l:URL = JR.className(Self).getResource("/help/Help.hs")
        Self.helpSet_AbstractInputAutomationFactory_t = JavaHelpUtil_S.getInstance().getHelpSet(url_l)
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_AbstractInputAutomationFactory
    End Method
    

    Method getConfigurationJPanel:JPanel()
        Return Self.jPanel_AbstractInputAutomationFactory_t
    End Method
    

    Method getHelpSet:HelpSet()
        Return Self.helpSet_AbstractInputAutomationFactory_t
    End Method
End Type

Type AbstractInputAutomationFactory_S
    Global jinst:AbstractInputAutomationFactory_S

    Function jc:AbstractInputAutomationFactory_S()
        If jinst = Null Then
            jinst = New AbstractInputAutomationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

