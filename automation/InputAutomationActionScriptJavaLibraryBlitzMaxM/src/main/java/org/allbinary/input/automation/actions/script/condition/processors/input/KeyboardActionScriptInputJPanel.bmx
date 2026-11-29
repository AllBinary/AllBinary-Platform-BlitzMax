' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses JPanel LogUtil CommonStrings KeyboardActionScriptInputInterface DefaultComboBoxModel TempInputRobotNames InputRobot KeyNameDefaultComboBoxModelFactory KeyCharDefaultComboBoxModelFactory Exception ComboBoxModel JInteger StringValidationUtil InputRobotFactory KeySingletonFactory JDialog JLabel JComboBox JTextField JRadioButton JButton Dimension SwingConstants ActionListener ActionEvent CommonPhoneStrings BorderFactory Insets GroupLayout JShort LayoutStyle

Type KeyboardActionScriptInputJPanel Extends JPanel
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field keyActionScriptInputInterface_KeyboardActionScriptInputJPanel:KeyboardActionScriptInputInterface
    Field addKeyJLabel_KeyboardActionScriptInputJPanel:JLabel
    Field delayBetweenJLabel_KeyboardActionScriptInputJPanel:JLabel
    Field delayJTextField_KeyboardActionScriptInputJPanel:JTextField
    Field holdTimeJLabel_KeyboardActionScriptInputJPanel:JLabel
    Field inputAutomationTypeJComboBox_KeyboardActionScriptInputJPanel:JComboBox
    Field inputTypeJLabel_KeyboardActionScriptInputJPanel:JLabel
    Field jLabel1_KeyboardActionScriptInputJPanel:JLabel
    Field jPanel1_KeyboardActionScriptInputJPanel:JPanel
    Field keyActionJButton_KeyboardActionScriptInputJPanel:JButton
    Field keyActionJDialog_KeyboardActionScriptInputJPanel:JDialog
    Field keyIntegerJComboBox_KeyboardActionScriptInputJPanel:JComboBox
    Field keyNameJComboBox_KeyboardActionScriptInputJPanel:JComboBox
    Field normalJRadioButton_KeyboardActionScriptInputJPanel:JRadioButton
    Field okJButton_KeyboardActionScriptInputJPanel:JButton
    Field pressJRadioButton_KeyboardActionScriptInputJPanel:JRadioButton
    Field releaseJRadioButton_KeyboardActionScriptInputJPanel:JRadioButton
    Field sequenceJRadioButton_KeyboardActionScriptInputJPanel:JRadioButton
    Field simultaneousJRadioButton_KeyboardActionScriptInputJPanel:JRadioButton
    Field testJLabel_KeyboardActionScriptInputJPanel:JLabel
    Field textJTextField_KeyboardActionScriptInputJPanel:JTextField
    Field timeJTextField_KeyboardActionScriptInputJPanel:JTextField
    Field titleJLabel_KeyboardActionScriptInputJPanel:JLabel

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_KeyboardActionScriptInputJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_KeyboardActionScriptInputJPanel:KeyboardActionScriptInputJPanel(keyActionScriptInputInterface:KeyboardActionScriptInputInterface)
        Self.jinit_JPanel()
        Self.jfields_KeyboardActionScriptInputJPanel()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        Self.initComponents()
        Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel = keyActionScriptInputInterface
        Local defaultComboBoxModel_l:DefaultComboBoxModel = New DefaultComboBoxModel.jinit_DefaultComboBoxModel()
        defaultComboBoxModel_l.addElement(TempInputRobotNames_S.jc().DX_NAME)
        defaultComboBoxModel_l.addElement(InputRobot_S.jc().NAME)
        Self.inputAutomationTypeJComboBox_KeyboardActionScriptInputJPanel.setModel(defaultComboBoxModel_l)
        Self.keyNameJComboBox_KeyboardActionScriptInputJPanel.setModel(KeyNameDefaultComboBoxModelFactory_S.getInstance())
        Self.keyIntegerJComboBox_KeyboardActionScriptInputJPanel.setModel(KeyCharDefaultComboBoxModelFactory_S.getInstance())
        If Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.isNormal() Then
            Self.normalJRadioButton_KeyboardActionScriptInputJPanel.setSelected(True)
            Self.pressJRadioButton_KeyboardActionScriptInputJPanel.setSelected(False)
            Self.releaseJRadioButton_KeyboardActionScriptInputJPanel.setSelected(False)
        ElseIf Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.isPress() Then
            Self.normalJRadioButton_KeyboardActionScriptInputJPanel.setSelected(False)
            Self.pressJRadioButton_KeyboardActionScriptInputJPanel.setSelected(True)
            Self.releaseJRadioButton_KeyboardActionScriptInputJPanel.setSelected(False)
        ElseIf Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.isRelease() Then
            Self.normalJRadioButton_KeyboardActionScriptInputJPanel.setSelected(False)
            Self.pressJRadioButton_KeyboardActionScriptInputJPanel.setSelected(False)
            Self.releaseJRadioButton_KeyboardActionScriptInputJPanel.setSelected(True)
        End If
        Self.set()
        Return Self
    End Method
    

    Method set()
        Local inputTypeComboBoxModel:ComboBoxModel = Self.inputAutomationTypeJComboBox_KeyboardActionScriptInputJPanel.getModel()
        inputTypeComboBoxModel.setSelectedItem(Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.getInputRobotInterface().getName())
        Self.textJTextField_KeyboardActionScriptInputJPanel.setText(Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.getText())
        Self.delayJTextField_KeyboardActionScriptInputJPanel.setText(JInteger_S.toString(Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.getDelayBetweenKeys()))
        Self.timeJTextField_KeyboardActionScriptInputJPanel.setText(JInteger_S.toString(Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.getTime()))
        Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.log()
    End Method
    

    Method updateInputType()
        Local comboBoxModel_l:ComboBoxModel = Self.inputAutomationTypeJComboBox_KeyboardActionScriptInputJPanel.getModel()
        Local selectedItem:String = String(comboBoxModel_l.getSelectedItem())
        If (Not StringValidationUtil_S.getInstance().isEmpty(selectedItem)) Then
            Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.setInputRobotInterface(InputRobotFactory_S.getInstance().get(selectedItem))
        End If
    End Method
    

    Method getSelectedKey:JInteger()
        Local comboBoxModel_l:ComboBoxModel = Self.keyNameJComboBox_KeyboardActionScriptInputJPanel.getModel()
        Local selectedItem:String = String(comboBoxModel_l.getSelectedItem())
        If (Not StringValidationUtil_S.getInstance().isEmpty(selectedItem)) Then
            Return JInteger(KeySingletonFactory_S.getHashtable().get(selectedItem))
        End If
        Return Null
    End Method
    

    Method updateKeys()
        Local text:String = Self.textJTextField_KeyboardActionScriptInputJPanel.getText()
        Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.setText(text)
    End Method
    

    Method update()
        Self.updateInputType()
        Self.updateKeys()
        Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.setTime(JInteger_S.valueOf(Self.timeJTextField_KeyboardActionScriptInputJPanel.getText()).intValue())
        Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.log()
    End Method
    

    Method getKeyActionJDialog:JDialog()
        Return Self.keyActionJDialog_KeyboardActionScriptInputJPanel
    End Method
    

    Method setKeyActionJDialog(keyActionJDialog:JDialog)
        Self.keyActionJDialog_KeyboardActionScriptInputJPanel = keyActionJDialog
    End Method
    

    Method initComponents()
        Self.keyActionJDialog_KeyboardActionScriptInputJPanel = New JDialog.jinit_JDialog()
        Self.titleJLabel_KeyboardActionScriptInputJPanel = New JLabel.jinit_JLabel()
        Self.addKeyJLabel_KeyboardActionScriptInputJPanel = New JLabel.jinit_JLabel()
        Self.keyNameJComboBox_KeyboardActionScriptInputJPanel = New JComboBox.jinit_JComboBox()
        Self.timeJTextField_KeyboardActionScriptInputJPanel = New JTextField.jinit_JTextField()
        Self.holdTimeJLabel_KeyboardActionScriptInputJPanel = New JLabel.jinit_JLabel()
        Self.inputAutomationTypeJComboBox_KeyboardActionScriptInputJPanel = New JComboBox.jinit_JComboBox()
        Self.inputTypeJLabel_KeyboardActionScriptInputJPanel = New JLabel.jinit_JLabel()
        Self.delayJTextField_KeyboardActionScriptInputJPanel = New JTextField.jinit_JTextField()
        Self.delayBetweenJLabel_KeyboardActionScriptInputJPanel = New JLabel.jinit_JLabel()
        Self.testJLabel_KeyboardActionScriptInputJPanel = New JLabel.jinit_JLabel()
        Self.textJTextField_KeyboardActionScriptInputJPanel = New JTextField.jinit_JTextField()
        Self.pressJRadioButton_KeyboardActionScriptInputJPanel = New JRadioButton.jinit_JRadioButton()
        Self.releaseJRadioButton_KeyboardActionScriptInputJPanel = New JRadioButton.jinit_JRadioButton()
        Self.normalJRadioButton_KeyboardActionScriptInputJPanel = New JRadioButton.jinit_JRadioButton()
        Self.simultaneousJRadioButton_KeyboardActionScriptInputJPanel = New JRadioButton.jinit_JRadioButton()
        Self.sequenceJRadioButton_KeyboardActionScriptInputJPanel = New JRadioButton.jinit_JRadioButton()
        Self.jPanel1_KeyboardActionScriptInputJPanel = New JPanel.jinit_JPanel()
        Self.okJButton_KeyboardActionScriptInputJPanel = New JButton.jinit_JButton()
        Self.keyIntegerJComboBox_KeyboardActionScriptInputJPanel = New JComboBox.jinit_JComboBox()
        Self.keyActionJButton_KeyboardActionScriptInputJPanel = New JButton.jinit_JButton()
        Self.jLabel1_KeyboardActionScriptInputJPanel = New JLabel.jinit_JLabel()
        Self.keyActionJDialog_KeyboardActionScriptInputJPanel.setMinimumSize(New Dimension.jinit_Dimension(255, 280))
        Self.titleJLabel_KeyboardActionScriptInputJPanel.setHorizontalAlignment(SwingConstants_S.jc().CENTER)
        Self.titleJLabel_KeyboardActionScriptInputJPanel.setText("Keyboard Input Options")
        Self.addKeyJLabel_KeyboardActionScriptInputJPanel.setText("Add Key:")
        Self.keyNameJComboBox_KeyboardActionScriptInputJPanel.addActionListener(New KeyboardActionScriptInputJPanel_j1.jinit_KeyboardActionScriptInputJPanel_j1(Self))
        Self.timeJTextField_KeyboardActionScriptInputJPanel.setText(CommonPhoneStrings_S.getInstance().ZERO)
        Self.holdTimeJLabel_KeyboardActionScriptInputJPanel.setText("Hold Time (ms):")
        Self.inputTypeJLabel_KeyboardActionScriptInputJPanel.setText("Input Type:")
        Self.delayJTextField_KeyboardActionScriptInputJPanel.setText(CommonPhoneStrings_S.getInstance().ZERO)
        Self.delayBetweenJLabel_KeyboardActionScriptInputJPanel.setText("Delay Between Keys (ms):")
        Self.testJLabel_KeyboardActionScriptInputJPanel.setText("Text:")
        Self.textJTextField_KeyboardActionScriptInputJPanel.setText(CommonPhoneStrings_S.getInstance().ZERO)
        Self.pressJRadioButton_KeyboardActionScriptInputJPanel.setText("Press")
        Self.pressJRadioButton_KeyboardActionScriptInputJPanel.setBorder(BorderFactory_S.createEmptyBorder(0, 0, 0, 0))
        Self.pressJRadioButton_KeyboardActionScriptInputJPanel.setMargin(New Insets.jinit_Insets(0, 0, 0, 0))
        Self.pressJRadioButton_KeyboardActionScriptInputJPanel.addActionListener(New KeyboardActionScriptInputJPanel_j2.jinit_KeyboardActionScriptInputJPanel_j2(Self))
        Self.releaseJRadioButton_KeyboardActionScriptInputJPanel.setText("Release")
        Self.releaseJRadioButton_KeyboardActionScriptInputJPanel.setBorder(BorderFactory_S.createEmptyBorder(0, 0, 0, 0))
        Self.releaseJRadioButton_KeyboardActionScriptInputJPanel.setMargin(New Insets.jinit_Insets(0, 0, 0, 0))
        Self.releaseJRadioButton_KeyboardActionScriptInputJPanel.addActionListener(New KeyboardActionScriptInputJPanel_j3.jinit_KeyboardActionScriptInputJPanel_j3(Self))
        Self.normalJRadioButton_KeyboardActionScriptInputJPanel.setSelected(True)
        Self.normalJRadioButton_KeyboardActionScriptInputJPanel.setText("Normal")
        Self.normalJRadioButton_KeyboardActionScriptInputJPanel.setBorder(BorderFactory_S.createEmptyBorder(0, 0, 0, 0))
        Self.normalJRadioButton_KeyboardActionScriptInputJPanel.setMargin(New Insets.jinit_Insets(0, 0, 0, 0))
        Self.normalJRadioButton_KeyboardActionScriptInputJPanel.addActionListener(New KeyboardActionScriptInputJPanel_j4.jinit_KeyboardActionScriptInputJPanel_j4(Self))
        Self.simultaneousJRadioButton_KeyboardActionScriptInputJPanel.setSelected(True)
        Self.simultaneousJRadioButton_KeyboardActionScriptInputJPanel.setText("Simultaneous")
        Self.simultaneousJRadioButton_KeyboardActionScriptInputJPanel.setBorder(BorderFactory_S.createEmptyBorder(0, 0, 0, 0))
        Self.simultaneousJRadioButton_KeyboardActionScriptInputJPanel.setMargin(New Insets.jinit_Insets(0, 0, 0, 0))
        Self.simultaneousJRadioButton_KeyboardActionScriptInputJPanel.addActionListener(New KeyboardActionScriptInputJPanel_j5.jinit_KeyboardActionScriptInputJPanel_j5(Self))
        Self.sequenceJRadioButton_KeyboardActionScriptInputJPanel.setText("Sequence")
        Self.sequenceJRadioButton_KeyboardActionScriptInputJPanel.setBorder(BorderFactory_S.createEmptyBorder(0, 0, 0, 0))
        Self.sequenceJRadioButton_KeyboardActionScriptInputJPanel.setMargin(New Insets.jinit_Insets(0, 0, 0, 0))
        Self.sequenceJRadioButton_KeyboardActionScriptInputJPanel.addActionListener(New KeyboardActionScriptInputJPanel_j6.jinit_KeyboardActionScriptInputJPanel_j6(Self))
        Self.okJButton_KeyboardActionScriptInputJPanel.setText("OK")
        Self.okJButton_KeyboardActionScriptInputJPanel.setHorizontalTextPosition(SwingConstants_S.jc().CENTER)
        Self.okJButton_KeyboardActionScriptInputJPanel.addActionListener(New KeyboardActionScriptInputJPanel_j7.jinit_KeyboardActionScriptInputJPanel_j7(Self))
        Self.jPanel1_KeyboardActionScriptInputJPanel.add(Self.okJButton_KeyboardActionScriptInputJPanel)
        Self.keyIntegerJComboBox_KeyboardActionScriptInputJPanel.addActionListener(New KeyboardActionScriptInputJPanel_j8.jinit_KeyboardActionScriptInputJPanel_j8(Self))
        Local keyActionJDialogLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.keyActionJDialog_KeyboardActionScriptInputJPanel.getContentPane())
        Self.keyActionJDialog_KeyboardActionScriptInputJPanel.getContentPane().setLayout(keyActionJDialogLayout)
        keyActionJDialogLayout.setHorizontalGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(keyActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(keyActionJDialogLayout.createSequentialGroup().addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING, False).addComponent(Self.addKeyJLabel_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addComponent(Self.inputTypeJLabel_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.TRAILING).addComponent(Self.inputAutomationTypeJComboBox_KeyboardActionScriptInputJPanel, 0, 148, JShort_S.jc().MAX_VALUE).addComponent(Self.textJTextField_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().Alignment.LEADING, GroupLayout_S.jc().DEFAULT_SIZE, 148, JShort_S.jc().MAX_VALUE).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(Self.keyNameJComboBox_KeyboardActionScriptInputJPanel, 0, 101, JShort_S.jc().MAX_VALUE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.keyIntegerJComboBox_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 41, GroupLayout_S.jc().PREFERRED_SIZE)))).addComponent(Self.testJLabel_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 60, GroupLayout_S.jc().PREFERRED_SIZE).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(Self.normalJRadioButton_KeyboardActionScriptInputJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.pressJRadioButton_KeyboardActionScriptInputJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.releaseJRadioButton_KeyboardActionScriptInputJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, 48, GroupLayout_S.jc().PREFERRED_SIZE)).addGroup(GroupLayout_S.jc().Alignment.TRAILING, keyActionJDialogLayout.createSequentialGroup().addComponent(Self.holdTimeJLabel_KeyboardActionScriptInputJPanel).addGap(22, 22, 22).addComponent(Self.timeJTextField_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 113, JShort_S.jc().MAX_VALUE)).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(Self.delayBetweenJLabel_KeyboardActionScriptInputJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, 15, JShort_S.jc().MAX_VALUE).addComponent(Self.delayJTextField_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 68, GroupLayout_S.jc().PREFERRED_SIZE)).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(Self.simultaneousJRadioButton_KeyboardActionScriptInputJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.sequenceJRadioButton_KeyboardActionScriptInputJPanel))).addContainerGap()).addComponent(Self.titleJLabel_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().Alignment.TRAILING, GroupLayout_S.jc().DEFAULT_SIZE, 229, JShort_S.jc().MAX_VALUE).addComponent(Self.jPanel1_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 229, JShort_S.jc().MAX_VALUE))
        keyActionJDialogLayout.setVerticalGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(Self.titleJLabel_KeyboardActionScriptInputJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.inputTypeJLabel_KeyboardActionScriptInputJPanel).addComponent(Self.inputAutomationTypeJComboBox_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.addKeyJLabel_KeyboardActionScriptInputJPanel).addComponent(Self.keyIntegerJComboBox_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.keyNameJComboBox_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.testJLabel_KeyboardActionScriptInputJPanel).addComponent(Self.textJTextField_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.pressJRadioButton_KeyboardActionScriptInputJPanel).addComponent(Self.normalJRadioButton_KeyboardActionScriptInputJPanel).addComponent(Self.releaseJRadioButton_KeyboardActionScriptInputJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.holdTimeJLabel_KeyboardActionScriptInputJPanel).addComponent(Self.timeJTextField_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.delayBetweenJLabel_KeyboardActionScriptInputJPanel).addComponent(Self.delayJTextField_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.simultaneousJRadioButton_KeyboardActionScriptInputJPanel).addComponent(Self.sequenceJRadioButton_KeyboardActionScriptInputJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jPanel1_KeyboardActionScriptInputJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addContainerGap()))
        Self.setMinimumSize(New Dimension.jinit_Dimension(100, 0))
        Self.keyActionJButton_KeyboardActionScriptInputJPanel.setText("Edit")
        Self.keyActionJButton_KeyboardActionScriptInputJPanel.addActionListener(New KeyboardActionScriptInputJPanel_j9.jinit_KeyboardActionScriptInputJPanel_j9(Self))
        Self.jLabel1_KeyboardActionScriptInputJPanel.setText("Key:")
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.jLabel1_KeyboardActionScriptInputJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, 49, JShort_S.jc().MAX_VALUE).addComponent(Self.keyActionJButton_KeyboardActionScriptInputJPanel)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel1_KeyboardActionScriptInputJPanel).addComponent(Self.keyActionJButton_KeyboardActionScriptInputJPanel)))
    End Method
    

    Method prependText(integer_l:JInteger)
        If integer_l <> Null Then
            Local newKey:String = ("&#" + integer_l.toString()) + ";"
            Self.textJTextField_KeyboardActionScriptInputJPanel.setText(newKey + Self.textJTextField_KeyboardActionScriptInputJPanel.getText())
        End If
    End Method
    

    Method keyIntegerJComboBoxActionPerformed(evt:ActionEvent)
        Self.keyIntegerJComboBox_KeyboardActionScriptInputJPanel.getSelectedIndex()
        Self.keyNameJComboBox_KeyboardActionScriptInputJPanel.setSelectedIndex(Self.keyIntegerJComboBox_KeyboardActionScriptInputJPanel.getSelectedIndex())
    End Method
    

    Method sequenceJRadioButtonActionPerformed(evt:ActionEvent)
        If Self.sequenceJRadioButton_KeyboardActionScriptInputJPanel.isSelected() Then
            Self.delayJTextField_KeyboardActionScriptInputJPanel.setText(CommonPhoneStrings_S.getInstance().ONE)
            Self.simultaneousJRadioButton_KeyboardActionScriptInputJPanel.setSelected(False)
        End If
    End Method
    

    Method simultaneousJRadioButtonActionPerformed(evt:ActionEvent)
        If Self.simultaneousJRadioButton_KeyboardActionScriptInputJPanel.isSelected() Then
            Self.delayJTextField_KeyboardActionScriptInputJPanel.setText(CommonPhoneStrings_S.getInstance().ZERO)
            Self.sequenceJRadioButton_KeyboardActionScriptInputJPanel.setSelected(False)
        End If
    End Method
    

    Method keyNameJComboBoxActionPerformed(evt:ActionEvent)
        Local integer_l:JInteger = Self.getSelectedKey()
        Self.prependText(integer_l)
        Self.keyIntegerJComboBox_KeyboardActionScriptInputJPanel.setSelectedIndex(Self.keyNameJComboBox_KeyboardActionScriptInputJPanel.getSelectedIndex())
    End Method
    

    Method okJButtonActionPerformed(evt:ActionEvent)
        Try
            Self.update()
            Self.getKeyActionJDialog().setVisible(False)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "okButtonActionPerformed", e)
        End Try
    End Method
    

    Method keyActionJButtonActionPerformed(evt:ActionEvent)
        Self.getKeyActionJDialog().setVisible(True)
    End Method
    

    Method normalJRadioButtonActionPerformed(evt:ActionEvent)
        If Self.normalJRadioButton_KeyboardActionScriptInputJPanel.isSelected() Then
            Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.setNormal()
            Self.pressJRadioButton_KeyboardActionScriptInputJPanel.setSelected(False)
            Self.releaseJRadioButton_KeyboardActionScriptInputJPanel.setSelected(False)
        End If
    End Method
    

    Method releaseJRadioButtonActionPerformed(evt:ActionEvent)
        If Self.releaseJRadioButton_KeyboardActionScriptInputJPanel.isSelected() Then
            Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.setRelease(True)
            Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.setPress(False)
            Self.pressJRadioButton_KeyboardActionScriptInputJPanel.setSelected(False)
            Self.normalJRadioButton_KeyboardActionScriptInputJPanel.setSelected(False)
        End If
    End Method
    

    Method pressJRadioButtonActionPerformed(evt:ActionEvent)
        If Self.pressJRadioButton_KeyboardActionScriptInputJPanel.isSelected() Then
            Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.setPress(True)
            Self.keyActionScriptInputInterface_KeyboardActionScriptInputJPanel.setRelease(False)
            Self.releaseJRadioButton_KeyboardActionScriptInputJPanel.setSelected(False)
            Self.normalJRadioButton_KeyboardActionScriptInputJPanel.setSelected(False)
        End If
    End Method
End Type

Type KeyboardActionScriptInputJPanel_S
    Global jinst:KeyboardActionScriptInputJPanel_S

    Function jc:KeyboardActionScriptInputJPanel_S()
        If jinst = Null Then
            jinst = New KeyboardActionScriptInputJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type KeyboardActionScriptInputJPanel_j1 Extends ActionListener
    Field jouter:KeyboardActionScriptInputJPanel

    Method jinit_KeyboardActionScriptInputJPanel_j1:KeyboardActionScriptInputJPanel_j1(jouter:KeyboardActionScriptInputJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.keyNameJComboBoxActionPerformed(evt)
            End Method
End Type

Type KeyboardActionScriptInputJPanel_j2 Extends ActionListener
    Field jouter:KeyboardActionScriptInputJPanel

    Method jinit_KeyboardActionScriptInputJPanel_j2:KeyboardActionScriptInputJPanel_j2(jouter:KeyboardActionScriptInputJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.pressJRadioButtonActionPerformed(evt)
            End Method
End Type

Type KeyboardActionScriptInputJPanel_j3 Extends ActionListener
    Field jouter:KeyboardActionScriptInputJPanel

    Method jinit_KeyboardActionScriptInputJPanel_j3:KeyboardActionScriptInputJPanel_j3(jouter:KeyboardActionScriptInputJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.releaseJRadioButtonActionPerformed(evt)
            End Method
End Type

Type KeyboardActionScriptInputJPanel_j4 Extends ActionListener
    Field jouter:KeyboardActionScriptInputJPanel

    Method jinit_KeyboardActionScriptInputJPanel_j4:KeyboardActionScriptInputJPanel_j4(jouter:KeyboardActionScriptInputJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.normalJRadioButtonActionPerformed(evt)
            End Method
End Type

Type KeyboardActionScriptInputJPanel_j5 Extends ActionListener
    Field jouter:KeyboardActionScriptInputJPanel

    Method jinit_KeyboardActionScriptInputJPanel_j5:KeyboardActionScriptInputJPanel_j5(jouter:KeyboardActionScriptInputJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.simultaneousJRadioButtonActionPerformed(evt)
            End Method
End Type

Type KeyboardActionScriptInputJPanel_j6 Extends ActionListener
    Field jouter:KeyboardActionScriptInputJPanel

    Method jinit_KeyboardActionScriptInputJPanel_j6:KeyboardActionScriptInputJPanel_j6(jouter:KeyboardActionScriptInputJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.sequenceJRadioButtonActionPerformed(evt)
            End Method
End Type

Type KeyboardActionScriptInputJPanel_j7 Extends ActionListener
    Field jouter:KeyboardActionScriptInputJPanel

    Method jinit_KeyboardActionScriptInputJPanel_j7:KeyboardActionScriptInputJPanel_j7(jouter:KeyboardActionScriptInputJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.okJButtonActionPerformed(evt)
            End Method
End Type

Type KeyboardActionScriptInputJPanel_j8 Extends ActionListener
    Field jouter:KeyboardActionScriptInputJPanel

    Method jinit_KeyboardActionScriptInputJPanel_j8:KeyboardActionScriptInputJPanel_j8(jouter:KeyboardActionScriptInputJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.keyIntegerJComboBoxActionPerformed(evt)
            End Method
End Type

Type KeyboardActionScriptInputJPanel_j9 Extends ActionListener
    Field jouter:KeyboardActionScriptInputJPanel

    Method jinit_KeyboardActionScriptInputJPanel_j9:KeyboardActionScriptInputJPanel_j9(jouter:KeyboardActionScriptInputJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.keyActionJButtonActionPerformed(evt)
            End Method
End Type

