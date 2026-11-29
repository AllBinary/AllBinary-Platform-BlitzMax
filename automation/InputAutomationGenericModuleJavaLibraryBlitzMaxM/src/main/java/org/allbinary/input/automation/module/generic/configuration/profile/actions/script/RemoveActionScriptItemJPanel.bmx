' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
' juses Panel LogUtil GenericProfileActionJPanel ProfileActionScriptConditionInterface JButton GridLayout ActionListener ActionEvent GenericProfileAction

Type RemoveActionScriptItemJPanel Extends Panel
    Field logUtil_t:LogUtil
    Field genericProfileActionJPanel_RemoveActionScriptItemJPanel_t:GenericProfileActionJPanel
    Field profileActionScriptConditionInterface_RemoveActionScriptItemJPanel_t:ProfileActionScriptConditionInterface
    Field removeJButton_RemoveActionScriptItemJPanel:JButton

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RemoveActionScriptItemJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_RemoveActionScriptItemJPanel:RemoveActionScriptItemJPanel(genericProfileActionJPanel_l:GenericProfileActionJPanel, profileActionScriptConditionInterface_l:ProfileActionScriptConditionInterface)
        Self.jinit_Panel()
        Self.jfields_RemoveActionScriptItemJPanel()
        Self.initComponents()
        Self.genericProfileActionJPanel_RemoveActionScriptItemJPanel_t = genericProfileActionJPanel_l
        Self.profileActionScriptConditionInterface_RemoveActionScriptItemJPanel_t = profileActionScriptConditionInterface_l
        Return Self
    End Method
    

    Method initComponents()
        Self.removeJButton_RemoveActionScriptItemJPanel = New JButton.jinit_JButton()
        Self.setLayout(New GridLayout.jinit_GridLayout())
        Self.removeJButton_RemoveActionScriptItemJPanel.setText("Remove")
        Self.removeJButton_RemoveActionScriptItemJPanel.addActionListener(New RemoveActionScriptItemJPanel_j1.jinit_RemoveActionScriptItemJPanel_j1(Self))
        Self.add(Self.removeJButton_RemoveActionScriptItemJPanel)
    End Method
    

    Method removeJButtonActionPerformed(evt:ActionEvent)
        Local genericProfileAction_l:GenericProfileAction = Self.genericProfileActionJPanel_RemoveActionScriptItemJPanel_t.getGenericProfileAction()
        If genericProfileAction_l = Null Then
            Self.logUtil_t.putF("GenericProfileAction was null", Self, "removeJButtonActionPerformed")
            Return
        End If
        genericProfileAction_l.getGenericProfileActionScript().removeCondition(Self.profileActionScriptConditionInterface_RemoveActionScriptItemJPanel_t)
        Self.genericProfileActionJPanel_RemoveActionScriptItemJPanel_t.updateProfileActionUI()
    End Method
End Type

Type RemoveActionScriptItemJPanel_S
    Global jinst:RemoveActionScriptItemJPanel_S

    Function jc:RemoveActionScriptItemJPanel_S()
        If jinst = Null Then
            jinst = New RemoveActionScriptItemJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type RemoveActionScriptItemJPanel_j1 Extends ActionListener
    Field jouter:RemoveActionScriptItemJPanel

    Method jinit_RemoveActionScriptItemJPanel_j1:RemoveActionScriptItemJPanel_j1(jouter:RemoveActionScriptItemJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.removeJButtonActionPerformed(evt)
            End Method
End Type

