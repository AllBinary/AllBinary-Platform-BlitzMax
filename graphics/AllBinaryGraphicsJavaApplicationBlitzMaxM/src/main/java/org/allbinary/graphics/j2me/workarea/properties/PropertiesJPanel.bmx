' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.properties
' juses JPanel JButton JTextField GridLayout Font

Type PropertiesJPanel Extends JPanel
    Field rotateJButton_PropertiesJPanel:JButton
    Field copyVerticalJButton_PropertiesJPanel:JButton
    Field leftJButton_PropertiesJPanel:JButton
    Field rotateJPanel_PropertiesJPanel:JPanel
    Field angleJTextField_PropertiesJPanel:JTextField
    Field workAreaPropertiesJPanel_PropertiesJPanel:JPanel
    Field modifierJPanel_PropertiesJPanel:JPanel
    Field upJButton_PropertiesJPanel:JButton
    Field jPanel8_PropertiesJPanel:JPanel
    Field downJButton_PropertiesJPanel:JButton
    Field jPanel7_PropertiesJPanel:JPanel
    Field rightJButton_PropertiesJPanel:JButton
    Field copyHorizontalJButton_PropertiesJPanel:JButton
    

    Method jinit_PropertiesJPanel:PropertiesJPanel()
        Self.jinit_JPanel()
        Self.initComponents()
        Return Self
    End Method
    

    Method set(panel:JPanel)
        Self.workAreaPropertiesJPanel_PropertiesJPanel.add(panel)
        Self.repaint()
    End Method
    

    Method initComponents()
        Self.workAreaPropertiesJPanel_PropertiesJPanel = New JPanel.jinit_JPanel()
        Self.modifierJPanel_PropertiesJPanel = New JPanel.jinit_JPanel()
        Self.copyVerticalJButton_PropertiesJPanel = New JButton.jinit_JButton()
        Self.copyHorizontalJButton_PropertiesJPanel = New JButton.jinit_JButton()
        Self.rotateJPanel_PropertiesJPanel = New JPanel.jinit_JPanel()
        Self.rotateJButton_PropertiesJPanel = New JButton.jinit_JButton()
        Self.angleJTextField_PropertiesJPanel = New JTextField.jinit_JTextField()
        Self.jPanel7_PropertiesJPanel = New JPanel.jinit_JPanel()
        Self.upJButton_PropertiesJPanel = New JButton.jinit_JButton()
        Self.downJButton_PropertiesJPanel = New JButton.jinit_JButton()
        Self.jPanel8_PropertiesJPanel = New JPanel.jinit_JPanel()
        Self.leftJButton_PropertiesJPanel = New JButton.jinit_JButton()
        Self.rightJButton_PropertiesJPanel = New JButton.jinit_JButton()
        Self.setLayout(New GridLayout.jinit_GridLayout(2, 1))
        Self.workAreaPropertiesJPanel_PropertiesJPanel.setLayout(New GridLayout.jinit_GridLayout())
        Self.add(Self.workAreaPropertiesJPanel_PropertiesJPanel)
        Self.modifierJPanel_PropertiesJPanel.setLayout(New GridLayout.jinit_GridLayout(6, 0))
        Self.copyVerticalJButton_PropertiesJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.copyVerticalJButton_PropertiesJPanel.setText("Copy Vertical")
        Self.modifierJPanel_PropertiesJPanel.add(Self.copyVerticalJButton_PropertiesJPanel)
        Self.copyHorizontalJButton_PropertiesJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.copyHorizontalJButton_PropertiesJPanel.setText("Copy Horizontal")
        Self.modifierJPanel_PropertiesJPanel.add(Self.copyHorizontalJButton_PropertiesJPanel)
        Self.rotateJPanel_PropertiesJPanel.setLayout(New GridLayout.jinit_GridLayout(1, 2))
        Self.rotateJButton_PropertiesJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.rotateJButton_PropertiesJPanel.setText("Rotate")
        Self.rotateJPanel_PropertiesJPanel.add(Self.rotateJButton_PropertiesJPanel)
        Self.angleJTextField_PropertiesJPanel.setText("Angle")
        Self.rotateJPanel_PropertiesJPanel.add(Self.angleJTextField_PropertiesJPanel)
        Self.modifierJPanel_PropertiesJPanel.add(Self.rotateJPanel_PropertiesJPanel)
        Self.jPanel7_PropertiesJPanel.setLayout(New GridLayout.jinit_GridLayout(1, 2))
        Self.upJButton_PropertiesJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.upJButton_PropertiesJPanel.setText("Up")
        Self.jPanel7_PropertiesJPanel.add(Self.upJButton_PropertiesJPanel)
        Self.downJButton_PropertiesJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.downJButton_PropertiesJPanel.setText("Down")
        Self.jPanel7_PropertiesJPanel.add(Self.downJButton_PropertiesJPanel)
        Self.modifierJPanel_PropertiesJPanel.add(Self.jPanel7_PropertiesJPanel)
        Self.jPanel8_PropertiesJPanel.setLayout(New GridLayout.jinit_GridLayout(1, 2))
        Self.leftJButton_PropertiesJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.leftJButton_PropertiesJPanel.setText("Left")
        Self.jPanel8_PropertiesJPanel.add(Self.leftJButton_PropertiesJPanel)
        Self.rightJButton_PropertiesJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.rightJButton_PropertiesJPanel.setText("Right")
        Self.jPanel8_PropertiesJPanel.add(Self.rightJButton_PropertiesJPanel)
        Self.modifierJPanel_PropertiesJPanel.add(Self.jPanel8_PropertiesJPanel)
        Self.add(Self.modifierJPanel_PropertiesJPanel)
    End Method
End Type

Type PropertiesJPanel_S
    Global jinst:PropertiesJPanel_S

    Function jc:PropertiesJPanel_S()
        If jinst = Null Then
            jinst = New PropertiesJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

