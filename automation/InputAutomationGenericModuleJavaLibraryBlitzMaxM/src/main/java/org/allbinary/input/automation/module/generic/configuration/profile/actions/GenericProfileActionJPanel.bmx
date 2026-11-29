' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile.actions
' juses JPanel LogUtil GenericProfileAction GenericProfileActionScriptJPanel JTreeInterfaceFactory GroupLayout JShort JScrollPane JLabel JButton Dimension ActionListener ActionEvent LayoutStyle TimeIntervalActionScriptCondition ProfileActionScriptConditionInterface AlwaysActionScriptCondition ColorAtActionScriptCondition

Type GenericProfileActionJPanel Extends JPanel
    Field logUtil_t:LogUtil
    Field genericProfileAction_GenericProfileActionJPanel_t:GenericProfileAction
    Field genericProfileActionScriptJPanel_GenericProfileActionJPanel_t:GenericProfileActionScriptJPanel
    Field blankProfileActionScriptJPanel_GenericProfileActionJPanel:JPanel
    Field genericProfileActionScriptJScrollPane_GenericProfileActionJPanel:JScrollPane
    Field ifJLabel_GenericProfileActionJPanel:JLabel
    Field newAlwaysJButton_GenericProfileActionJPanel:JButton
    Field newColorAtJButton_GenericProfileActionJPanel:JButton
    Field newTimeIntervalJButton_GenericProfileActionJPanel:JButton

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GenericProfileActionJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GenericProfileActionJPanel:GenericProfileActionJPanel()
        Self.jinit_JPanel()
        Self.jfields_GenericProfileActionJPanel()
        Self.initComponents()
        Return Self
    End Method
    

    Method updateProfileActionUI()
        Self.blankProfileActionScriptJPanel_GenericProfileActionJPanel.removeAll()
        Local genericProfileActionScriptJPanel_l:GenericProfileActionScriptJPanel = New GenericProfileActionScriptJPanel.jinit_GenericProfileActionScriptJPanel()
        JTreeInterfaceFactory_S.getInstance().set(genericProfileActionScriptJPanel_l)
        Self.setGenericProfileActionScriptJPanel(genericProfileActionScriptJPanel_l)
        Self.getGenericProfileActionScriptJPanel().setGenericProfileActionScript(Self.getGenericProfileAction().getGenericProfileActionScript())
        Self.getGenericProfileActionScriptJPanel().updateJTree()
        Local layout:GroupLayout = GroupLayout(Self.blankProfileActionScriptJPanel_GenericProfileActionJPanel.getLayout())
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 395, JShort_S.jc().MAX_VALUE).addComponent(Self.getGenericProfileActionScriptJPanel(), GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 256, JShort_S.jc().MAX_VALUE).addComponent(Self.getGenericProfileActionScriptJPanel(), GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE))
        Self.logUtil_t.putF("Updated UI", Self, "updateUI")
    End Method
    

    Method getGenericProfileAction:GenericProfileAction()
        Return Self.genericProfileAction_GenericProfileActionJPanel_t
    End Method
    

    Method setGenericProfileAction(genericProfileAction_l:GenericProfileAction)
        Self.genericProfileAction_GenericProfileActionJPanel_t = genericProfileAction_l
    End Method
    

    Method getGenericProfileActionScriptJPanel:GenericProfileActionScriptJPanel()
        Return Self.genericProfileActionScriptJPanel_GenericProfileActionJPanel_t
    End Method
    

    Method setGenericProfileActionScriptJPanel(genericProfileActionScriptJPanel_l:GenericProfileActionScriptJPanel)
        Self.genericProfileActionScriptJPanel_GenericProfileActionJPanel_t = genericProfileActionScriptJPanel_l
    End Method
    

    Method initComponents()
        Self.genericProfileActionScriptJScrollPane_GenericProfileActionJPanel = New JScrollPane.jinit_JScrollPane()
        Self.blankProfileActionScriptJPanel_GenericProfileActionJPanel = New JPanel.jinit_JPanel()
        Self.ifJLabel_GenericProfileActionJPanel = New JLabel.jinit_JLabel()
        Self.newColorAtJButton_GenericProfileActionJPanel = New JButton.jinit_JButton()
        Self.newTimeIntervalJButton_GenericProfileActionJPanel = New JButton.jinit_JButton()
        Self.newAlwaysJButton_GenericProfileActionJPanel = New JButton.jinit_JButton()
        Self.setMinimumSize(New Dimension.jinit_Dimension(440, 275))
        Self.setPreferredSize(New Dimension.jinit_Dimension(440, 275))
        Self.genericProfileActionScriptJScrollPane_GenericProfileActionJPanel.setPreferredSize(New Dimension.jinit_Dimension(474, 270))
        Self.blankProfileActionScriptJPanel_GenericProfileActionJPanel.setMinimumSize(New Dimension.jinit_Dimension(400, 200))
        Local blankProfileActionScriptJPanelLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.blankProfileActionScriptJPanel_GenericProfileActionJPanel)
        Self.blankProfileActionScriptJPanel_GenericProfileActionJPanel.setLayout(blankProfileActionScriptJPanelLayout)
        blankProfileActionScriptJPanelLayout.setHorizontalGroup(blankProfileActionScriptJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 9996, JShort_S.jc().MAX_VALUE))
        blankProfileActionScriptJPanelLayout.setVerticalGroup(blankProfileActionScriptJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 9967, JShort_S.jc().MAX_VALUE))
        Self.genericProfileActionScriptJScrollPane_GenericProfileActionJPanel.setViewportView(Self.blankProfileActionScriptJPanel_GenericProfileActionJPanel)
        Self.ifJLabel_GenericProfileActionJPanel.setText("Conditions:")
        Self.newColorAtJButton_GenericProfileActionJPanel.setText("Color Range At")
        Self.newColorAtJButton_GenericProfileActionJPanel.addActionListener(New GenericProfileActionJPanel_j1.jinit_GenericProfileActionJPanel_j1(Self))
        Self.newTimeIntervalJButton_GenericProfileActionJPanel.setText("Time Interval")
        Self.newTimeIntervalJButton_GenericProfileActionJPanel.addActionListener(New GenericProfileActionJPanel_j2.jinit_GenericProfileActionJPanel_j2(Self))
        Self.newAlwaysJButton_GenericProfileActionJPanel.setText("Always On/Off")
        Self.newAlwaysJButton_GenericProfileActionJPanel.addActionListener(New GenericProfileActionJPanel_j3.jinit_GenericProfileActionJPanel_j3(Self))
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.ifJLabel_GenericProfileActionJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.newColorAtJButton_GenericProfileActionJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.newTimeIntervalJButton_GenericProfileActionJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.newAlwaysJButton_GenericProfileActionJPanel).addContainerGap(61, JShort_S.jc().MAX_VALUE)).addComponent(Self.genericProfileActionScriptJScrollPane_GenericProfileActionJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 440, JShort_S.jc().MAX_VALUE))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.ifJLabel_GenericProfileActionJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 14, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.newColorAtJButton_GenericProfileActionJPanel).addComponent(Self.newTimeIntervalJButton_GenericProfileActionJPanel).addComponent(Self.newAlwaysJButton_GenericProfileActionJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.genericProfileActionScriptJScrollPane_GenericProfileActionJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 246, JShort_S.jc().MAX_VALUE)))
    End Method
    

    Method newTimeIntervalJButtonActionPerformed(evt:ActionEvent)
        Self.logUtil_t.putF("New Time Interval Action Condition", Self, "newTimeIntervalJButtonActionPerformed")
        Self.getGenericProfileAction().getGenericProfileActionScript().addCondition(ProfileActionScriptConditionInterface(New TimeIntervalActionScriptCondition.jinit_TimeIntervalActionScriptCondition()))
        Self.updateProfileActionUI()
    End Method
    

    Method newAlwaysJButtonActionPerformed(evt:ActionEvent)
        Self.logUtil_t.putF("New EveryTime Action Condition", Self, "newEveryTimeJButtonActionPerformed")
        Self.getGenericProfileAction().getGenericProfileActionScript().addCondition(ProfileActionScriptConditionInterface(New AlwaysActionScriptCondition.jinit_AlwaysActionScriptCondition()))
        Self.updateProfileActionUI()
    End Method
    

    Method newColorAtJButtonActionPerformed(evt:ActionEvent)
        Self.logUtil_t.putF("New Color At Action Condition", Self, "newColorAtJButtonActionPerformed")
        Self.getGenericProfileAction().getGenericProfileActionScript().addCondition(ProfileActionScriptConditionInterface(New ColorAtActionScriptCondition.jinit_ColorAtActionScriptCondition()))
        Self.updateProfileActionUI()
    End Method
End Type

Type GenericProfileActionJPanel_S
    Global jinst:GenericProfileActionJPanel_S

    Function jc:GenericProfileActionJPanel_S()
        If jinst = Null Then
            jinst = New GenericProfileActionJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type GenericProfileActionJPanel_j1 Extends ActionListener
    Field jouter:GenericProfileActionJPanel

    Method jinit_GenericProfileActionJPanel_j1:GenericProfileActionJPanel_j1(jouter:GenericProfileActionJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.newColorAtJButtonActionPerformed(evt)
            End Method
End Type

Type GenericProfileActionJPanel_j2 Extends ActionListener
    Field jouter:GenericProfileActionJPanel

    Method jinit_GenericProfileActionJPanel_j2:GenericProfileActionJPanel_j2(jouter:GenericProfileActionJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.newTimeIntervalJButtonActionPerformed(evt)
            End Method
End Type

Type GenericProfileActionJPanel_j3 Extends ActionListener
    Field jouter:GenericProfileActionJPanel

    Method jinit_GenericProfileActionJPanel_j3:GenericProfileActionJPanel_j3(jouter:GenericProfileActionJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.newAlwaysJButtonActionPerformed(evt)
            End Method
End Type

