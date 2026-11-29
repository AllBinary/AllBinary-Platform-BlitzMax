' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses JPanel LogUtil CommonStrings AlwaysActionScriptConditionInterface JDialog JLabel JButton JComboBox Dimension ActionListener ActionEvent DefaultComboBoxModel GroupLayout LayoutStyle JShort

Type AlwaysActionScriptConditionJPanel Extends JPanel
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field alwaysActionScriptConditionInterface_AlwaysActionScriptConditionJPanel_t:AlwaysActionScriptConditionInterface
    Field alwaysActionJButton_AlwaysActionScriptConditionJPanel:JButton
    Field alwaysActionJDialog_AlwaysActionScriptConditionJPanel:JDialog
    Field alwaysJComboBox_AlwaysActionScriptConditionJPanel:JComboBox
    Field jLabel1_AlwaysActionScriptConditionJPanel:JLabel
    Field jLabel2_AlwaysActionScriptConditionJPanel:JLabel
    Field okJButton_AlwaysActionScriptConditionJPanel:JButton
    Field titleJLabel_AlwaysActionScriptConditionJPanel:JLabel

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AlwaysActionScriptConditionJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_AlwaysActionScriptConditionJPanel:AlwaysActionScriptConditionJPanel(alwaysActionScriptConditionInterface_l:AlwaysActionScriptConditionInterface)
        Self.jinit_JPanel()
        Self.jfields_AlwaysActionScriptConditionJPanel()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        Self.initComponents()
        Self.alwaysActionScriptConditionInterface_AlwaysActionScriptConditionJPanel_t = alwaysActionScriptConditionInterface_l
        Self.set()
        Return Self
    End Method
    

    Method set()
        If Self.alwaysActionScriptConditionInterface_AlwaysActionScriptConditionJPanel_t.isIsOn() Then
            Self.alwaysJComboBox_AlwaysActionScriptConditionJPanel.setSelectedIndex(0)
        Else
            Self.alwaysJComboBox_AlwaysActionScriptConditionJPanel.setSelectedIndex(1)
        End If
        Self.alwaysActionScriptConditionInterface_AlwaysActionScriptConditionJPanel_t.log()
    End Method
    

    Method update()
        If Self.alwaysJComboBox_AlwaysActionScriptConditionJPanel.getSelectedIndex() = 0 Then
            Self.alwaysActionScriptConditionInterface_AlwaysActionScriptConditionJPanel_t.setIsOn(True)
        Else
            Self.alwaysActionScriptConditionInterface_AlwaysActionScriptConditionJPanel_t.setIsOn(False)
        End If
        Self.alwaysActionScriptConditionInterface_AlwaysActionScriptConditionJPanel_t.log()
    End Method
    

    Method getAlwaysActionJDialog:JDialog()
        Return Self.alwaysActionJDialog_AlwaysActionScriptConditionJPanel
    End Method
    

    Method setAlwaysActionJDialog(alwaysActionJDialog:JDialog)
        Self.alwaysActionJDialog_AlwaysActionScriptConditionJPanel = alwaysActionJDialog
    End Method
    

    Method initComponents()
        Self.alwaysActionJDialog_AlwaysActionScriptConditionJPanel = New JDialog.jinit_JDialog()
        Self.titleJLabel_AlwaysActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.okJButton_AlwaysActionScriptConditionJPanel = New JButton.jinit_JButton()
        Self.jLabel2_AlwaysActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.alwaysJComboBox_AlwaysActionScriptConditionJPanel = New JComboBox.jinit_JComboBox()
        Self.alwaysActionJButton_AlwaysActionScriptConditionJPanel = New JButton.jinit_JButton()
        Self.jLabel1_AlwaysActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.alwaysActionJDialog_AlwaysActionScriptConditionJPanel.setMinimumSize(New Dimension.jinit_Dimension(250, 150))
        Self.titleJLabel_AlwaysActionScriptConditionJPanel.setText("Always Condition Options")
        Self.okJButton_AlwaysActionScriptConditionJPanel.setText("OK")
        Self.okJButton_AlwaysActionScriptConditionJPanel.addActionListener(New AlwaysActionScriptConditionJPanel_j1.jinit_AlwaysActionScriptConditionJPanel_j1(Self))
        Self.jLabel2_AlwaysActionScriptConditionJPanel.setText("On:")
        Self.alwaysJComboBox_AlwaysActionScriptConditionJPanel.setModel(New DefaultComboBoxModel.jinit_DefaultComboBoxModel([String("true"), String("false")]))
        Local alwaysActionJDialogLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.alwaysActionJDialog_AlwaysActionScriptConditionJPanel.getContentPane())
        Self.alwaysActionJDialog_AlwaysActionScriptConditionJPanel.getContentPane().setLayout(alwaysActionJDialogLayout)
        alwaysActionJDialogLayout.setHorizontalGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addGap(47, 47, 47).addGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING, False).addGroup(GroupLayout_S.jc().Alignment.TRAILING, alwaysActionJDialogLayout.createSequentialGroup().addComponent(Self.jLabel2_AlwaysActionScriptConditionJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addComponent(Self.alwaysJComboBox_AlwaysActionScriptConditionJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addComponent(Self.titleJLabel_AlwaysActionScriptConditionJPanel))).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addGap(79, 79, 79).addComponent(Self.okJButton_AlwaysActionScriptConditionJPanel))).addContainerGap(45, JShort_S.jc().MAX_VALUE)))
        alwaysActionJDialogLayout.setVerticalGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(Self.titleJLabel_AlwaysActionScriptConditionJPanel).addGap(20, 20, 20).addGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.alwaysJComboBox_AlwaysActionScriptConditionJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.jLabel2_AlwaysActionScriptConditionJPanel)).addGap(15, 15, 15).addComponent(Self.okJButton_AlwaysActionScriptConditionJPanel).addContainerGap()))
        Self.setMinimumSize(New Dimension.jinit_Dimension(100, 0))
        Self.alwaysActionJButton_AlwaysActionScriptConditionJPanel.setText("Edit")
        Self.alwaysActionJButton_AlwaysActionScriptConditionJPanel.addActionListener(New AlwaysActionScriptConditionJPanel_j2.jinit_AlwaysActionScriptConditionJPanel_j2(Self))
        Self.jLabel1_AlwaysActionScriptConditionJPanel.setText("Always:")
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.jLabel1_AlwaysActionScriptConditionJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, 33, JShort_S.jc().MAX_VALUE).addComponent(Self.alwaysActionJButton_AlwaysActionScriptConditionJPanel)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel1_AlwaysActionScriptConditionJPanel).addComponent(Self.alwaysActionJButton_AlwaysActionScriptConditionJPanel)))
    End Method
    

    Method okJButtonActionPerformed(evt:ActionEvent)
        Self.update()
        Self.getAlwaysActionJDialog().setVisible(False)
    End Method
    

    Method alwaysActionJButtonActionPerformed(evt:ActionEvent)
        Self.getAlwaysActionJDialog().setVisible(True)
    End Method
End Type

Type AlwaysActionScriptConditionJPanel_S
    Global jinst:AlwaysActionScriptConditionJPanel_S

    Function jc:AlwaysActionScriptConditionJPanel_S()
        If jinst = Null Then
            jinst = New AlwaysActionScriptConditionJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type AlwaysActionScriptConditionJPanel_j1 Extends ActionListener
    Field jouter:AlwaysActionScriptConditionJPanel

    Method jinit_AlwaysActionScriptConditionJPanel_j1:AlwaysActionScriptConditionJPanel_j1(jouter:AlwaysActionScriptConditionJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.okJButtonActionPerformed(evt)
            End Method
End Type

Type AlwaysActionScriptConditionJPanel_j2 Extends ActionListener
    Field jouter:AlwaysActionScriptConditionJPanel

    Method jinit_AlwaysActionScriptConditionJPanel_j2:AlwaysActionScriptConditionJPanel_j2(jouter:AlwaysActionScriptConditionJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.alwaysActionJButtonActionPerformed(evt)
            End Method
End Type

