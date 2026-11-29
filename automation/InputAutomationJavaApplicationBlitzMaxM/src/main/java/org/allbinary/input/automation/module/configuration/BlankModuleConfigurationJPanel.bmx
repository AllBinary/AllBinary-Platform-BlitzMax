' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.configuration
' juses JPanel JLabel GroupLayout JShort

Type BlankModuleConfigurationJPanel Extends JPanel
    Field jLabel1_BlankModuleConfigurationJPanel:JLabel
    

    Method jinit_BlankModuleConfigurationJPanel:BlankModuleConfigurationJPanel()
        Self.jinit_JPanel()
        Self.initComponents()
        Return Self
    End Method
    

    Method initComponents()
        Self.jLabel1_BlankModuleConfigurationJPanel = New JLabel.jinit_JLabel()
        Self.jLabel1_BlankModuleConfigurationJPanel.setText("No Configuration Available")
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(GroupLayout_S.jc().Alignment.TRAILING, layout.createSequentialGroup().addContainerGap(231, JShort_S.jc().MAX_VALUE).addComponent(Self.jLabel1_BlankModuleConfigurationJPanel).addGap(225, 225, 225)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(Self.jLabel1_BlankModuleConfigurationJPanel).addContainerGap(362, JShort_S.jc().MAX_VALUE)))
    End Method
End Type

Type BlankModuleConfigurationJPanel_S
    Global jinst:BlankModuleConfigurationJPanel_S

    Function jc:BlankModuleConfigurationJPanel_S()
        If jinst = Null Then
            jinst = New BlankModuleConfigurationJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

