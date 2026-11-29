' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic
' juses AbstractInputAutomationFactory InputAutomationModuleData GenericModuleConfigurationJPanel Exception GenericProfile GenericInputAutomationAction InputAutomationActionInterface GenericInputAutomationWorker NoMotionRectangleConstraints NoImageComparatorConstraints RunnableInterface

Type GenericModuleFactory Extends AbstractInputAutomationFactory
    

    Method jinit_GenericModuleFactory:GenericModuleFactory()
        Self.jinit_AbstractInputAutomationFactory(GenericModuleFactory_S.jc().NAME, New GenericModuleConfigurationJPanel.jinit_GenericModuleConfigurationJPanel())
        Return Self
    End Method
    

    Method getInstance:RunnableInterface()
        Local genericProfile_l:GenericProfile = (GenericModuleConfigurationJPanel(Self.getConfigurationJPanel())).getSelectedGenericProfile()
        Local inputAutomationActionInterface_l:InputAutomationActionInterface = InputAutomationActionInterface(New GenericInputAutomationAction.jinit_GenericInputAutomationAction())
        Return RunnableInterface(New GenericInputAutomationWorker.jinit_GenericInputAutomationWorker(inputAutomationActionInterface_l, genericProfile_l, New NoMotionRectangleConstraints.jinit_NoMotionRectangleConstraints(), New NoImageComparatorConstraints.jinit_NoImageComparatorConstraints()))
    End Method
End Type

Type GenericModuleFactory_S
    Global jinst:GenericModuleFactory_S
    Field NAME:String

    Function jc:GenericModuleFactory_S()
        If jinst = Null Then
            jinst = New GenericModuleFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "Generic" + InputAutomationModuleData_S.jc().MODULE_NAME_END
    End Method
End Type

