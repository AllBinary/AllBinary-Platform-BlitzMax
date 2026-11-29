' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses JPanel LogUtil CommonStrings TimeIntervalActionScriptConditionInterface JInteger JTextField JDialog JLabel JButton Dimension ActionListener ActionEvent GroupLayout JShort LayoutStyle

Type TimeIntervalActionScriptConditionJPanel Extends JPanel
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field timeIntervalActionScriptConditionInterface_TimeIntervalActionScriptConditionJPanel_t:TimeIntervalActionScriptConditionInterface
    Field jLabel1_TimeIntervalActionScriptConditionJPanel:JLabel
    Field jLabel2_TimeIntervalActionScriptConditionJPanel:JLabel
    Field okJButton_TimeIntervalActionScriptConditionJPanel:JButton
    Field timeIntervalActionJButton_TimeIntervalActionScriptConditionJPanel:JButton
    Field timeIntervalActionJDialog_TimeIntervalActionScriptConditionJPanel:JDialog
    Field timeIntervalJTextField_TimeIntervalActionScriptConditionJPanel:JTextField
    Field titleJLabel_TimeIntervalActionScriptConditionJPanel:JLabel

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TimeIntervalActionScriptConditionJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_TimeIntervalActionScriptConditionJPanel:TimeIntervalActionScriptConditionJPanel(timeIntervalActionScriptConditionInterface_l:TimeIntervalActionScriptConditionInterface)
        Self.jinit_JPanel()
        Self.jfields_TimeIntervalActionScriptConditionJPanel()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        Self.initComponents()
        Self.timeIntervalActionScriptConditionInterface_TimeIntervalActionScriptConditionJPanel_t = timeIntervalActionScriptConditionInterface_l
        Self.set()
        Return Self
    End Method
    

    Method set()
        Self.getTimeIntervalJTextField().setText(JInteger_S.toString(Self.timeIntervalActionScriptConditionInterface_TimeIntervalActionScriptConditionJPanel_t.getTimeDelayHelper().delay))
        Self.timeIntervalActionScriptConditionInterface_TimeIntervalActionScriptConditionJPanel_t.log()
    End Method
    

    Method update()
        Self.timeIntervalActionScriptConditionInterface_TimeIntervalActionScriptConditionJPanel_t.getTimeDelayHelper().delay = JInteger_S.valueOf(Self.getTimeIntervalJTextField().getText())
        Self.timeIntervalActionScriptConditionInterface_TimeIntervalActionScriptConditionJPanel_t.log()
    End Method
    

    Method getTimeIntervalJTextField:JTextField()
        Return Self.timeIntervalJTextField_TimeIntervalActionScriptConditionJPanel
    End Method
    

    Method setTimeIntervalJTextField(timeIntervalJTextField:JTextField)
        Self.timeIntervalJTextField_TimeIntervalActionScriptConditionJPanel = timeIntervalJTextField
    End Method
    

    Method getTimeIntervalActionJDialog:JDialog()
        Return Self.timeIntervalActionJDialog_TimeIntervalActionScriptConditionJPanel
    End Method
    

    Method setTimeIntervalActionJDialog(timeIntervalActionJDialog:JDialog)
        Self.timeIntervalActionJDialog_TimeIntervalActionScriptConditionJPanel = timeIntervalActionJDialog
    End Method
    

    Method initComponents()
        Self.timeIntervalActionJDialog_TimeIntervalActionScriptConditionJPanel = New JDialog.jinit_JDialog()
        Self.titleJLabel_TimeIntervalActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.okJButton_TimeIntervalActionScriptConditionJPanel = New JButton.jinit_JButton()
        Self.jLabel2_TimeIntervalActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.timeIntervalJTextField_TimeIntervalActionScriptConditionJPanel = New JTextField.jinit_JTextField()
        Self.timeIntervalActionJButton_TimeIntervalActionScriptConditionJPanel = New JButton.jinit_JButton()
        Self.jLabel1_TimeIntervalActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.timeIntervalActionJDialog_TimeIntervalActionScriptConditionJPanel.setMinimumSize(New Dimension.jinit_Dimension(250, 150))
        Self.titleJLabel_TimeIntervalActionScriptConditionJPanel.setText("Time Interval Condition Options")
        Self.okJButton_TimeIntervalActionScriptConditionJPanel.setText("OK")
        Self.okJButton_TimeIntervalActionScriptConditionJPanel.addActionListener(New TimeIntervalActionScriptConditionJPanel_j1.jinit_TimeIntervalActionScriptConditionJPanel_j1(Self))
        Self.jLabel2_TimeIntervalActionScriptConditionJPanel.setText("Time (ms):")
        Local timeIntervalActionJDialogLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.timeIntervalActionJDialog_TimeIntervalActionScriptConditionJPanel.getContentPane())
        Self.timeIntervalActionJDialog_TimeIntervalActionScriptConditionJPanel.getContentPane().setLayout(timeIntervalActionJDialogLayout)
        timeIntervalActionJDialogLayout.setHorizontalGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(timeIntervalActionJDialogLayout.createSequentialGroup().addGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.TRAILING).addGroup(GroupLayout_S.jc().Alignment.LEADING, timeIntervalActionJDialogLayout.createSequentialGroup().addGap(82, 82, 82).addComponent(Self.okJButton_TimeIntervalActionScriptConditionJPanel)).addGroup(GroupLayout_S.jc().Alignment.LEADING, timeIntervalActionJDialogLayout.createSequentialGroup().addGap(32, 32, 32).addGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(timeIntervalActionJDialogLayout.createSequentialGroup().addComponent(Self.jLabel2_TimeIntervalActionScriptConditionJPanel).addGap(16, 16, 16).addComponent(Self.timeIntervalJTextField_TimeIntervalActionScriptConditionJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 85, JShort_S.jc().MAX_VALUE)).addComponent(Self.titleJLabel_TimeIntervalActionScriptConditionJPanel)))).addContainerGap(36, JShort_S.jc().MAX_VALUE)))
        timeIntervalActionJDialogLayout.setVerticalGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(timeIntervalActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(Self.titleJLabel_TimeIntervalActionScriptConditionJPanel).addGap(20, 20, 20).addGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel2_TimeIntervalActionScriptConditionJPanel).addComponent(Self.timeIntervalJTextField_TimeIntervalActionScriptConditionJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addGap(15, 15, 15).addComponent(Self.okJButton_TimeIntervalActionScriptConditionJPanel).addContainerGap()))
        Self.setMinimumSize(New Dimension.jinit_Dimension(100, 0))
        Self.timeIntervalActionJButton_TimeIntervalActionScriptConditionJPanel.setText("Edit")
        Self.timeIntervalActionJButton_TimeIntervalActionScriptConditionJPanel.addActionListener(New TimeIntervalActionScriptConditionJPanel_j2.jinit_TimeIntervalActionScriptConditionJPanel_j2(Self))
        Self.jLabel1_TimeIntervalActionScriptConditionJPanel.setText("Time Interval:")
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.jLabel1_TimeIntervalActionScriptConditionJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addComponent(Self.timeIntervalActionJButton_TimeIntervalActionScriptConditionJPanel)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel1_TimeIntervalActionScriptConditionJPanel).addComponent(Self.timeIntervalActionJButton_TimeIntervalActionScriptConditionJPanel)))
    End Method
    

    Method okJButtonActionPerformed(evt:ActionEvent)
        Self.update()
        Self.getTimeIntervalActionJDialog().setVisible(False)
    End Method
    

    Method timeIntervalActionJButtonActionPerformed(evt:ActionEvent)
        Self.getTimeIntervalActionJDialog().setVisible(True)
    End Method
End Type

Type TimeIntervalActionScriptConditionJPanel_S
    Global jinst:TimeIntervalActionScriptConditionJPanel_S

    Function jc:TimeIntervalActionScriptConditionJPanel_S()
        If jinst = Null Then
            jinst = New TimeIntervalActionScriptConditionJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type TimeIntervalActionScriptConditionJPanel_j1 Extends ActionListener
    Field jouter:TimeIntervalActionScriptConditionJPanel

    Method jinit_TimeIntervalActionScriptConditionJPanel_j1:TimeIntervalActionScriptConditionJPanel_j1(jouter:TimeIntervalActionScriptConditionJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.okJButtonActionPerformed(evt)
            End Method
End Type

Type TimeIntervalActionScriptConditionJPanel_j2 Extends ActionListener
    Field jouter:TimeIntervalActionScriptConditionJPanel

    Method jinit_TimeIntervalActionScriptConditionJPanel_j2:TimeIntervalActionScriptConditionJPanel_j2(jouter:TimeIntervalActionScriptConditionJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.timeIntervalActionJButtonActionPerformed(evt)
            End Method
End Type

