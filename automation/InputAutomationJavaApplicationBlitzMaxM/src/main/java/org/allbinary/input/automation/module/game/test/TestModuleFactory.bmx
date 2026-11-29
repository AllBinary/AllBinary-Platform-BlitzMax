' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.game.test
' juses AbstractInputAutomationFactory InputAutomationModuleData BlankModuleConfigurationJPanel JPanel RunnableInterface Exception

Type TestModuleFactory Extends AbstractInputAutomationFactory
    Field blankModuleConfigurationJPanel_TestModuleFactory_t:BlankModuleConfigurationJPanel
    

    Method jinit_TestModuleFactory:TestModuleFactory()
        Self.jinit_AbstractInputAutomationFactory(TestModuleFactory_S.jc().NAME, New BlankModuleConfigurationJPanel.jinit_BlankModuleConfigurationJPanel())
        Return Self
    End Method
    

    Method getName:String()
        Return TestModuleFactory_S.jc().NAME
    End Method
    

    Method getConfigurationJPanel:JPanel()
        Return Self.blankModuleConfigurationJPanel_TestModuleFactory_t
    End Method
    

    Method getInstance:RunnableInterface()
        Return Null
    End Method
End Type

Type TestModuleFactory_S
    Global jinst:TestModuleFactory_S
    Field NAME:String

    Function jc:TestModuleFactory_S()
        If jinst = Null Then
            jinst = New TestModuleFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "Test New Game" + InputAutomationModuleData_S.jc().MODULE_NAME_END
    End Method
End Type

