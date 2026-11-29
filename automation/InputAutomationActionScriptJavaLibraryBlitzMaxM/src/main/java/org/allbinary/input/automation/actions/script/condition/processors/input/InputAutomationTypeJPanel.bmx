' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses JPanel JComboBox JLabel DefaultComboBoxModel GroupLayout LayoutStyle JShort

Type InputAutomationTypeJPanel Extends JPanel
    Field inputAutomationTypeJComboBox_InputAutomationTypeJPanel:JComboBox
    Field jLabel1_InputAutomationTypeJPanel:JLabel
    

    Method jinit_InputAutomationTypeJPanel:InputAutomationTypeJPanel()
        Self.jinit_JPanel()
        Self.initComponents()
        Return Self
    End Method
    

    Method getInputAutomationTypeJComboBox:JComboBox()
        Return Self.inputAutomationTypeJComboBox_InputAutomationTypeJPanel
    End Method
    

    Method setInputAutomationTypeJComboBox(inputAutomationTypeJComboBox:JComboBox)
        Self.inputAutomationTypeJComboBox_InputAutomationTypeJPanel = inputAutomationTypeJComboBox
    End Method
    

    Method initComponents()
        Self.inputAutomationTypeJComboBox_InputAutomationTypeJPanel = New JComboBox.jinit_JComboBox()
        Self.jLabel1_InputAutomationTypeJPanel = New JLabel.jinit_JLabel()
        Self.inputAutomationTypeJComboBox_InputAutomationTypeJPanel.setModel(New DefaultComboBoxModel.jinit_DefaultComboBoxModel([String("DirectX"), String("DirectX 8"), String("Low Level"), String("Java Robot")]))
        Self.jLabel1_InputAutomationTypeJPanel.setText("Input Type:")
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.jLabel1_InputAutomationTypeJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.inputAutomationTypeJComboBox_InputAutomationTypeJPanel, 0, 98, JShort_S.jc().MAX_VALUE)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel1_InputAutomationTypeJPanel).addComponent(Self.inputAutomationTypeJComboBox_InputAutomationTypeJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)))
    End Method
End Type

Type InputAutomationTypeJPanel_S
    Global jinst:InputAutomationTypeJPanel_S

    Function jc:InputAutomationTypeJPanel_S()
        If jinst = Null Then
            jinst = New InputAutomationTypeJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

