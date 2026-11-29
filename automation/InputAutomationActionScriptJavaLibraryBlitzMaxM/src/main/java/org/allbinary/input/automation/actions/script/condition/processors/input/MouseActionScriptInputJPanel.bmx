' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses JPanel LogUtil CommonStrings MouseActionScriptInputInterface CommonLabels DefaultComboBoxModel TempInputRobotNames InputRobot Exception ComboBoxModel InputEvent JInteger StringValidationUtil InputRobotFactory JDialog JLabel JButton JCheckBox JTextField JComboBox Dimension ActionListener ActionEvent CommonPhoneStrings BorderFactory Insets GroupLayout LayoutStyle JShort

Type MouseActionScriptInputJPanel Extends JPanel
    Field logUtil_t:LogUtil
    Field commonStrings_MouseActionScriptInputJPanel_t:CommonStrings
    Field mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t:MouseActionScriptInputInterface
    Field button1JCheckBox_MouseActionScriptInputJPanel:JCheckBox
    Field button2JCheckBox_MouseActionScriptInputJPanel:JCheckBox
    Field inputAutomationTypeJComboBox_MouseActionScriptInputJPanel:JComboBox
    Field inputTypeJLabel_MouseActionScriptInputJPanel:JLabel
    Field jLabel1_MouseActionScriptInputJPanel:JLabel
    Field jLabel2_MouseActionScriptInputJPanel:JLabel
    Field jLabel3_MouseActionScriptInputJPanel:JLabel
    Field jLabel4_MouseActionScriptInputJPanel:JLabel
    Field jLabel5_MouseActionScriptInputJPanel:JLabel
    Field jLabel6_MouseActionScriptInputJPanel:JLabel
    Field mouseActionJButton_MouseActionScriptInputJPanel:JButton
    Field mouseActionJDialog_MouseActionScriptInputJPanel:JDialog
    Field mouseDelayJTextField_MouseActionScriptInputJPanel:JTextField
    Field mouseXJTextField_MouseActionScriptInputJPanel:JTextField
    Field mouseYJTextField_MouseActionScriptInputJPanel:JTextField
    Field okJButton_MouseActionScriptInputJPanel:JButton
    Field titleJLabel_MouseActionScriptInputJPanel:JLabel

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MouseActionScriptInputJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_MouseActionScriptInputJPanel_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_MouseActionScriptInputJPanel:MouseActionScriptInputJPanel(mouseActionScriptInputInterface_l:MouseActionScriptInputInterface)
        Self.jinit_JPanel()
        Self.jfields_MouseActionScriptInputJPanel()
        Self.logUtil_t.putF(CommonLabels_S.getInstance().START + JR.str(mouseActionScriptInputInterface_l), Self, Self.commonStrings_MouseActionScriptInputJPanel_t.CONSTRUCTOR)
        Self.initComponents()
        Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t = mouseActionScriptInputInterface_l
        Local defaultComboBoxModel_l:DefaultComboBoxModel = New DefaultComboBoxModel.jinit_DefaultComboBoxModel()
        defaultComboBoxModel_l.addElement(TempInputRobotNames_S.jc().LOW_NAME)
        defaultComboBoxModel_l.addElement(TempInputRobotNames_S.jc().SYS_NAME)
        defaultComboBoxModel_l.addElement(InputRobot_S.jc().NAME)
        Self.inputAutomationTypeJComboBox_MouseActionScriptInputJPanel.setModel(defaultComboBoxModel_l)
        Self.set()
        Return Self
    End Method
    

    Method set()
        Local inputTypeComboBoxModel:ComboBoxModel = Self.inputAutomationTypeJComboBox_MouseActionScriptInputJPanel.getModel()
        inputTypeComboBoxModel.setSelectedItem(Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getInputRobotInterface().getName())
        If (Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getButtonClicks() & InputEvent_S.jc().BUTTON1_MASK) <> 0 Then
            Self.button1JCheckBox_MouseActionScriptInputJPanel.setSelected(True)
        Else
            Self.button1JCheckBox_MouseActionScriptInputJPanel.setSelected(False)
        End If
        If (Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getButtonClicks() & InputEvent_S.jc().BUTTON2_MASK) <> 0 Then
            Self.button2JCheckBox_MouseActionScriptInputJPanel.setSelected(True)
        Else
            Self.button2JCheckBox_MouseActionScriptInputJPanel.setSelected(False)
        End If
        Self.mouseDelayJTextField_MouseActionScriptInputJPanel.setText(JInteger_S.toString(Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getTime()))
        Self.mouseXJTextField_MouseActionScriptInputJPanel.setText(JInteger_S.toString(Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getPoint().x))
        Self.mouseYJTextField_MouseActionScriptInputJPanel.setText(JInteger_S.toString(Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getPoint().y))
        Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.log()
    End Method
    

    Method updateInputType()
        Local comboBoxModel_l:ComboBoxModel = Self.inputAutomationTypeJComboBox_MouseActionScriptInputJPanel.getModel()
        Local selectedItem:String = String(comboBoxModel_l.getSelectedItem())
        If (Not StringValidationUtil_S.getInstance().isEmpty(selectedItem)) Then
            Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.setInputRobotInterface(InputRobotFactory_S.getInstance().get(selectedItem))
        End If
    End Method
    

    Method update()
        Self.updateInputType()
        Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.setTime(JInteger_S.valueOf(Self.mouseDelayJTextField_MouseActionScriptInputJPanel.getText()))
        Self.logUtil_t.putF("Button State: " + String(Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getButtonClicks()), Self, "update")
        If Self.button1JCheckBox_MouseActionScriptInputJPanel.isSelected() Then
            If (Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getButtonClicks() & InputEvent_S.jc().BUTTON1_MASK) = 0 Then
                Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.setButtonClicks(Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getButtonClicks() | InputEvent_S.jc().BUTTON1_MASK)
                Self.logUtil_t.putF("Button 1 Selected: " + String(Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getButtonClicks()), Self, "update")
            End If
        Else
            If (Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getButtonClicks() & InputEvent_S.jc().BUTTON1_MASK) <> 0 Then
                Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.setButtonClicks(Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getButtonClicks() ~ InputEvent_S.jc().BUTTON1_MASK)
                Self.logUtil_t.putF("Button 1 Deselected: " + String(Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getButtonClicks()), Self, "update")
            End If
        End If
        If Self.button2JCheckBox_MouseActionScriptInputJPanel.isSelected() Then
            If (Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getButtonClicks() & InputEvent_S.jc().BUTTON2_MASK) = 0 Then
                Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.setButtonClicks(Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getButtonClicks() | InputEvent_S.jc().BUTTON2_MASK)
                Self.logUtil_t.putF("Button 2 Selected: " + String(Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getButtonClicks()), Self, "update")
            End If
        Else
            If (Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getButtonClicks() & InputEvent_S.jc().BUTTON2_MASK) <> 0 Then
                Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.setButtonClicks(Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getButtonClicks() ~ InputEvent_S.jc().BUTTON2_MASK)
                Self.logUtil_t.putF("Button 2 Deselected: " + String(Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getButtonClicks()), Self, "update")
            End If
        End If
        Local mouseXString:String = Self.mouseXJTextField_MouseActionScriptInputJPanel.getText()
        If (Not StringValidationUtil_S.getInstance().isEmpty(mouseXString)) And StringValidationUtil_S.getInstance().isNumber(mouseXString) Then
            Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getPoint().x = JInteger_S.parseInt(mouseXString)
        End If
        Local mouseYString:String = Self.mouseYJTextField_MouseActionScriptInputJPanel.getText()
        If (Not StringValidationUtil_S.getInstance().isEmpty(mouseYString)) And StringValidationUtil_S.getInstance().isNumber(mouseYString) Then
            Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.getPoint().y = JInteger_S.parseInt(mouseYString)
        End If
        Self.mouseActionScriptInputInterface_MouseActionScriptInputJPanel_t.log()
    End Method
    

    Method getMouseActionJDialog:JDialog()
        Return Self.mouseActionJDialog_MouseActionScriptInputJPanel
    End Method
    

    Method setMouseActionJDialog(mouseActionJDialog:JDialog)
        Self.mouseActionJDialog_MouseActionScriptInputJPanel = mouseActionJDialog
    End Method
    

    Method initComponents()
        Self.mouseActionJDialog_MouseActionScriptInputJPanel = New JDialog.jinit_JDialog()
        Self.titleJLabel_MouseActionScriptInputJPanel = New JLabel.jinit_JLabel()
        Self.okJButton_MouseActionScriptInputJPanel = New JButton.jinit_JButton()
        Self.jLabel2_MouseActionScriptInputJPanel = New JLabel.jinit_JLabel()
        Self.jLabel3_MouseActionScriptInputJPanel = New JLabel.jinit_JLabel()
        Self.button1JCheckBox_MouseActionScriptInputJPanel = New JCheckBox.jinit_JCheckBox()
        Self.button2JCheckBox_MouseActionScriptInputJPanel = New JCheckBox.jinit_JCheckBox()
        Self.jLabel4_MouseActionScriptInputJPanel = New JLabel.jinit_JLabel()
        Self.mouseXJTextField_MouseActionScriptInputJPanel = New JTextField.jinit_JTextField()
        Self.jLabel5_MouseActionScriptInputJPanel = New JLabel.jinit_JLabel()
        Self.mouseYJTextField_MouseActionScriptInputJPanel = New JTextField.jinit_JTextField()
        Self.inputTypeJLabel_MouseActionScriptInputJPanel = New JLabel.jinit_JLabel()
        Self.inputAutomationTypeJComboBox_MouseActionScriptInputJPanel = New JComboBox.jinit_JComboBox()
        Self.jLabel6_MouseActionScriptInputJPanel = New JLabel.jinit_JLabel()
        Self.mouseDelayJTextField_MouseActionScriptInputJPanel = New JTextField.jinit_JTextField()
        Self.mouseActionJButton_MouseActionScriptInputJPanel = New JButton.jinit_JButton()
        Self.jLabel1_MouseActionScriptInputJPanel = New JLabel.jinit_JLabel()
        Self.mouseActionJDialog_MouseActionScriptInputJPanel.setMinimumSize(New Dimension.jinit_Dimension(275, 185))
        Self.titleJLabel_MouseActionScriptInputJPanel.setText("Mouse Input Options")
        Self.okJButton_MouseActionScriptInputJPanel.setText("OK")
        Self.okJButton_MouseActionScriptInputJPanel.addActionListener(New MouseActionScriptInputJPanel_j1.jinit_MouseActionScriptInputJPanel_j1(Self))
        Self.jLabel2_MouseActionScriptInputJPanel.setText("Buttons:")
        Self.jLabel3_MouseActionScriptInputJPanel.setText("Move To:")
        Self.button1JCheckBox_MouseActionScriptInputJPanel.setText(CommonPhoneStrings_S.getInstance().ONE)
        Self.button1JCheckBox_MouseActionScriptInputJPanel.setBorder(BorderFactory_S.createEmptyBorder(0, 0, 0, 0))
        Self.button1JCheckBox_MouseActionScriptInputJPanel.setMargin(New Insets.jinit_Insets(0, 0, 0, 0))
        Self.button2JCheckBox_MouseActionScriptInputJPanel.setText(CommonPhoneStrings_S.getInstance().TWO)
        Self.button2JCheckBox_MouseActionScriptInputJPanel.setBorder(BorderFactory_S.createEmptyBorder(0, 0, 0, 0))
        Self.button2JCheckBox_MouseActionScriptInputJPanel.setMargin(New Insets.jinit_Insets(0, 0, 0, 0))
        Self.button2JCheckBox_MouseActionScriptInputJPanel.addActionListener(New MouseActionScriptInputJPanel_j2.jinit_MouseActionScriptInputJPanel_j2(Self))
        Self.jLabel4_MouseActionScriptInputJPanel.setText("x:")
        Self.mouseXJTextField_MouseActionScriptInputJPanel.setText(CommonPhoneStrings_S.getInstance().ZERO)
        Self.jLabel5_MouseActionScriptInputJPanel.setText("y:")
        Self.mouseYJTextField_MouseActionScriptInputJPanel.setText(CommonPhoneStrings_S.getInstance().ZERO)
        Self.inputTypeJLabel_MouseActionScriptInputJPanel.setText("Input Type:")
        Self.jLabel6_MouseActionScriptInputJPanel.setText("Delay:")
        Self.mouseDelayJTextField_MouseActionScriptInputJPanel.setText("100")
        Local mouseActionJDialogLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.mouseActionJDialog_MouseActionScriptInputJPanel.getContentPane())
        Self.mouseActionJDialog_MouseActionScriptInputJPanel.getContentPane().setLayout(mouseActionJDialogLayout)
        mouseActionJDialogLayout.setHorizontalGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(mouseActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.inputTypeJLabel_MouseActionScriptInputJPanel).addGroup(GroupLayout_S.jc().Alignment.TRAILING, mouseActionJDialogLayout.createSequentialGroup().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(GroupLayout_S.jc().Alignment.TRAILING, mouseActionJDialogLayout.createSequentialGroup().addComponent(Self.jLabel2_MouseActionScriptInputJPanel).addGap(25, 25, 25)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.jLabel3_MouseActionScriptInputJPanel).addComponent(Self.jLabel6_MouseActionScriptInputJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED))).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.mouseDelayJTextField_MouseActionScriptInputJPanel, GroupLayout_S.jc().Alignment.TRAILING, GroupLayout_S.jc().DEFAULT_SIZE, 154, JShort_S.jc().MAX_VALUE).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(Self.titleJLabel_MouseActionScriptInputJPanel).addGap(45, 45, 45)).addGroup(GroupLayout_S.jc().Alignment.TRAILING, mouseActionJDialogLayout.createSequentialGroup().addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.inputAutomationTypeJComboBox_MouseActionScriptInputJPanel, 0, 154, JShort_S.jc().MAX_VALUE)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(Self.button1JCheckBox_MouseActionScriptInputJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.button2JCheckBox_MouseActionScriptInputJPanel)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.TRAILING).addGroup(mouseActionJDialogLayout.createSequentialGroup().addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.okJButton_MouseActionScriptInputJPanel)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(Self.jLabel4_MouseActionScriptInputJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, 5, JShort_S.jc().MAX_VALUE).addComponent(Self.mouseXJTextField_MouseActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 59, GroupLayout_S.jc().PREFERRED_SIZE))).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jLabel5_MouseActionScriptInputJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.mouseYJTextField_MouseActionScriptInputJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 62, JShort_S.jc().MAX_VALUE))))).addContainerGap()))
        mouseActionJDialogLayout.setVerticalGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(Self.titleJLabel_MouseActionScriptInputJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.inputTypeJLabel_MouseActionScriptInputJPanel).addComponent(Self.inputAutomationTypeJComboBox_MouseActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.jLabel2_MouseActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 15, GroupLayout_S.jc().PREFERRED_SIZE).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.button1JCheckBox_MouseActionScriptInputJPanel).addComponent(Self.button2JCheckBox_MouseActionScriptInputJPanel))).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel6_MouseActionScriptInputJPanel).addComponent(Self.mouseDelayJTextField_MouseActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel3_MouseActionScriptInputJPanel).addComponent(Self.jLabel4_MouseActionScriptInputJPanel).addComponent(Self.jLabel5_MouseActionScriptInputJPanel).addComponent(Self.mouseYJTextField_MouseActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.mouseXJTextField_MouseActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addComponent(Self.okJButton_MouseActionScriptInputJPanel).addContainerGap()))
        Self.setMinimumSize(New Dimension.jinit_Dimension(100, 0))
        Self.mouseActionJButton_MouseActionScriptInputJPanel.setText("Edit")
        Self.mouseActionJButton_MouseActionScriptInputJPanel.addActionListener(New MouseActionScriptInputJPanel_j3.jinit_MouseActionScriptInputJPanel_j3(Self))
        Self.jLabel1_MouseActionScriptInputJPanel.setText("Mouse:")
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.jLabel1_MouseActionScriptInputJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, 36, JShort_S.jc().MAX_VALUE).addComponent(Self.mouseActionJButton_MouseActionScriptInputJPanel)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel1_MouseActionScriptInputJPanel).addComponent(Self.mouseActionJButton_MouseActionScriptInputJPanel)))
    End Method
    

    Method button2JCheckBoxActionPerformed(evt:ActionEvent)
    End Method
    

    Method okJButtonActionPerformed(evt:ActionEvent)
        Try
            Self.update()
            Self.getMouseActionJDialog().setVisible(False)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_MouseActionScriptInputJPanel_t.EXCEPTION, Self, "okButtonActionPerformed", e)
        End Try
    End Method
    

    Method mouseActionJButtonActionPerformed(evt:ActionEvent)
        Self.getMouseActionJDialog().setVisible(True)
    End Method
End Type

Type MouseActionScriptInputJPanel_S
    Global jinst:MouseActionScriptInputJPanel_S

    Function jc:MouseActionScriptInputJPanel_S()
        If jinst = Null Then
            jinst = New MouseActionScriptInputJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type MouseActionScriptInputJPanel_j1 Extends ActionListener
    Field jouter:MouseActionScriptInputJPanel

    Method jinit_MouseActionScriptInputJPanel_j1:MouseActionScriptInputJPanel_j1(jouter:MouseActionScriptInputJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.okJButtonActionPerformed(evt)
            End Method
End Type

Type MouseActionScriptInputJPanel_j2 Extends ActionListener
    Field jouter:MouseActionScriptInputJPanel

    Method jinit_MouseActionScriptInputJPanel_j2:MouseActionScriptInputJPanel_j2(jouter:MouseActionScriptInputJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.button2JCheckBoxActionPerformed(evt)
            End Method
End Type

Type MouseActionScriptInputJPanel_j3 Extends ActionListener
    Field jouter:MouseActionScriptInputJPanel

    Method jinit_MouseActionScriptInputJPanel_j3:MouseActionScriptInputJPanel_j3(jouter:MouseActionScriptInputJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.mouseActionJButtonActionPerformed(evt)
            End Method
End Type

