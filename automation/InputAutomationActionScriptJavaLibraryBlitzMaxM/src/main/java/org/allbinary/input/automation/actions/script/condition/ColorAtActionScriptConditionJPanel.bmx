' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses JPanel LogUtil CommonStrings ColorAtActionScriptConditionInterface ColorRangeInterface JInteger StringValidationUtil JTextField JLabel JDialog JButton Dimension ActionListener ActionEvent GroupLayout LayoutStyle JShort

Type ColorAtActionScriptConditionJPanel Extends JPanel
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field colorAtActionScriptConditionInterface_ColorAtActionScriptConditionJPanel_t:ColorAtActionScriptConditionInterface
    Field blueJLabel_ColorAtActionScriptConditionJPanel:JLabel
    Field colorAtActionJButton_ColorAtActionScriptConditionJPanel:JButton
    Field colorAtActionJDialog_ColorAtActionScriptConditionJPanel:JDialog
    Field colorAtXJTextField_ColorAtActionScriptConditionJPanel:JTextField
    Field colorAtYJTextField_ColorAtActionScriptConditionJPanel:JTextField
    Field colorRangeJLabel_ColorAtActionScriptConditionJPanel:JLabel
    Field greenJLabel_ColorAtActionScriptConditionJPanel:JLabel
    Field jLabel1_ColorAtActionScriptConditionJPanel:JLabel
    Field locationJLabel_ColorAtActionScriptConditionJPanel:JLabel
    Field maxBlueJTextField_ColorAtActionScriptConditionJPanel:JTextField
    Field maxGreenJTextField_ColorAtActionScriptConditionJPanel:JTextField
    Field maxJLabel_ColorAtActionScriptConditionJPanel:JLabel
    Field maxRedJTextField_ColorAtActionScriptConditionJPanel:JTextField
    Field minBlueJTextField_ColorAtActionScriptConditionJPanel:JTextField
    Field minGreenJTextField_ColorAtActionScriptConditionJPanel:JTextField
    Field minJLabel_ColorAtActionScriptConditionJPanel:JLabel
    Field minRedJTextField_ColorAtActionScriptConditionJPanel:JTextField
    Field okJButton_ColorAtActionScriptConditionJPanel:JButton
    Field redJLabel_ColorAtActionScriptConditionJPanel:JLabel
    Field titleJLabel_ColorAtActionScriptConditionJPanel:JLabel
    Field xJLabel_ColorAtActionScriptConditionJPanel:JLabel
    Field yJLabel_ColorAtActionScriptConditionJPanel:JLabel

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ColorAtActionScriptConditionJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_ColorAtActionScriptConditionJPanel:ColorAtActionScriptConditionJPanel(colorAtActionScriptConditionInterface_l:ColorAtActionScriptConditionInterface)
        Self.jinit_JPanel()
        Self.jfields_ColorAtActionScriptConditionJPanel()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        Self.initComponents()
        Self.colorAtActionScriptConditionInterface_ColorAtActionScriptConditionJPanel_t = colorAtActionScriptConditionInterface_l
        Self.set()
        Return Self
    End Method
    

    Method set()
        Local colorRangeInterface_l:ColorRangeInterface = Self.colorAtActionScriptConditionInterface_ColorAtActionScriptConditionJPanel_t.getColorRangeInterface()
        Self.getMinRedJTextField().setText(JInteger_S.toString(colorRangeInterface_l.getMinRed()))
        Self.getMaxRedJTextField().setText(JInteger_S.toString(colorRangeInterface_l.getMaxRed()))
        Self.getMinGreenJTextField().setText(JInteger_S.toString(colorRangeInterface_l.getMinGreen()))
        Self.getMaxGreenJTextField().setText(JInteger_S.toString(colorRangeInterface_l.getMaxGreen()))
        Self.getMinBlueJTextField().setText(JInteger_S.toString(colorRangeInterface_l.getMinBlue()))
        Self.getMaxBlueJTextField().setText(JInteger_S.toString(colorRangeInterface_l.getMaxBlue()))
        Self.getColorAtXJTextField().setText(JInteger_S.toString(Self.colorAtActionScriptConditionInterface_ColorAtActionScriptConditionJPanel_t.getPoint().x))
        Self.getColorAtYJTextField().setText(JInteger_S.toString(Self.colorAtActionScriptConditionInterface_ColorAtActionScriptConditionJPanel_t.getPoint().y))
        Self.colorAtActionScriptConditionInterface_ColorAtActionScriptConditionJPanel_t.log()
    End Method
    

    Method update()
        Local colorRangeInterface_l:ColorRangeInterface = Self.colorAtActionScriptConditionInterface_ColorAtActionScriptConditionJPanel_t.getColorRangeInterface()
        colorRangeInterface_l.setMinRed(JInteger_S.valueOf(Self.getMinRedJTextField().getText()).intValue())
        colorRangeInterface_l.setMaxRed(JInteger_S.valueOf(Self.getMaxRedJTextField().getText()).intValue())
        colorRangeInterface_l.setMinGreen(JInteger_S.valueOf(Self.getMinGreenJTextField().getText()).intValue())
        colorRangeInterface_l.setMaxGreen(JInteger_S.valueOf(Self.getMaxGreenJTextField().getText()).intValue())
        colorRangeInterface_l.setMinBlue(JInteger_S.valueOf(Self.getMinBlueJTextField().getText()).intValue())
        colorRangeInterface_l.setMaxBlue(JInteger_S.valueOf(Self.getMaxBlueJTextField().getText()).intValue())
        Local xString:String = Self.getColorAtXJTextField().getText()
        If (Not StringValidationUtil_S.getInstance().isEmpty(xString)) And StringValidationUtil_S.getInstance().isNumber(xString) Then
            Self.colorAtActionScriptConditionInterface_ColorAtActionScriptConditionJPanel_t.getPoint().x = JInteger_S.parseInt(xString)
        End If
        Local yString:String = Self.getColorAtYJTextField().getText()
        If (Not StringValidationUtil_S.getInstance().isEmpty(yString)) And StringValidationUtil_S.getInstance().isNumber(yString) Then
            Self.colorAtActionScriptConditionInterface_ColorAtActionScriptConditionJPanel_t.getPoint().y = JInteger_S.parseInt(xString)
        End If
        Self.colorAtActionScriptConditionInterface_ColorAtActionScriptConditionJPanel_t.log()
    End Method
    

    Method getColorAtXJTextField:JTextField()
        Return Self.colorAtXJTextField_ColorAtActionScriptConditionJPanel
    End Method
    

    Method setColorAtXJTextField(colorAtXJTextField:JTextField)
        Self.colorAtXJTextField_ColorAtActionScriptConditionJPanel = colorAtXJTextField
    End Method
    

    Method getColorAtYJTextField:JTextField()
        Return Self.colorAtYJTextField_ColorAtActionScriptConditionJPanel
    End Method
    

    Method setColorAtYJTextField(colorAtYJTextField:JTextField)
        Self.colorAtYJTextField_ColorAtActionScriptConditionJPanel = colorAtYJTextField
    End Method
    

    Method getMaxBlueJTextField:JTextField()
        Return Self.maxBlueJTextField_ColorAtActionScriptConditionJPanel
    End Method
    

    Method setMaxBlueJTextField(maxBlueJTextField:JTextField)
        Self.maxBlueJTextField_ColorAtActionScriptConditionJPanel = maxBlueJTextField
    End Method
    

    Method getMaxGreenJTextField:JTextField()
        Return Self.maxGreenJTextField_ColorAtActionScriptConditionJPanel
    End Method
    

    Method setMaxGreenJTextField(maxGreenJTextField:JTextField)
        Self.maxGreenJTextField_ColorAtActionScriptConditionJPanel = maxGreenJTextField
    End Method
    

    Method getMaxRedJTextField:JTextField()
        Return Self.maxRedJTextField_ColorAtActionScriptConditionJPanel
    End Method
    

    Method setMaxRedJTextField(maxRedJTextField:JTextField)
        Self.maxRedJTextField_ColorAtActionScriptConditionJPanel = maxRedJTextField
    End Method
    

    Method getMinBlueJTextField:JTextField()
        Return Self.minBlueJTextField_ColorAtActionScriptConditionJPanel
    End Method
    

    Method setMinBlueJTextField(minBlueJTextField:JTextField)
        Self.minBlueJTextField_ColorAtActionScriptConditionJPanel = minBlueJTextField
    End Method
    

    Method getMinGreenJTextField:JTextField()
        Return Self.minGreenJTextField_ColorAtActionScriptConditionJPanel
    End Method
    

    Method setMinGreenJTextField(minGreenJTextField:JTextField)
        Self.minGreenJTextField_ColorAtActionScriptConditionJPanel = minGreenJTextField
    End Method
    

    Method getMinRedJTextField:JTextField()
        Return Self.minRedJTextField_ColorAtActionScriptConditionJPanel
    End Method
    

    Method setMinRedJTextField(minRedJTextField:JTextField)
        Self.minRedJTextField_ColorAtActionScriptConditionJPanel = minRedJTextField
    End Method
    

    Method getYJLabel:JLabel()
        Return Self.yJLabel_ColorAtActionScriptConditionJPanel
    End Method
    

    Method setYJLabel(yJLabel:JLabel)
        Self.yJLabel_ColorAtActionScriptConditionJPanel = yJLabel
    End Method
    

    Method getColorAtActionJDialog:JDialog()
        Return Self.colorAtActionJDialog_ColorAtActionScriptConditionJPanel
    End Method
    

    Method setColorAtActionJDialog(colorAtActionJDialog:JDialog)
        Self.colorAtActionJDialog_ColorAtActionScriptConditionJPanel = colorAtActionJDialog
    End Method
    

    Method initComponents()
        Self.colorAtActionJDialog_ColorAtActionScriptConditionJPanel = New JDialog.jinit_JDialog()
        Self.titleJLabel_ColorAtActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.locationJLabel_ColorAtActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.colorAtXJTextField_ColorAtActionScriptConditionJPanel = New JTextField.jinit_JTextField()
        Self.xJLabel_ColorAtActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.yJLabel_ColorAtActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.colorAtYJTextField_ColorAtActionScriptConditionJPanel = New JTextField.jinit_JTextField()
        Self.colorRangeJLabel_ColorAtActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.redJLabel_ColorAtActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.minJLabel_ColorAtActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.maxJLabel_ColorAtActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.greenJLabel_ColorAtActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.blueJLabel_ColorAtActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.minRedJTextField_ColorAtActionScriptConditionJPanel = New JTextField.jinit_JTextField()
        Self.maxRedJTextField_ColorAtActionScriptConditionJPanel = New JTextField.jinit_JTextField()
        Self.maxGreenJTextField_ColorAtActionScriptConditionJPanel = New JTextField.jinit_JTextField()
        Self.minBlueJTextField_ColorAtActionScriptConditionJPanel = New JTextField.jinit_JTextField()
        Self.maxBlueJTextField_ColorAtActionScriptConditionJPanel = New JTextField.jinit_JTextField()
        Self.okJButton_ColorAtActionScriptConditionJPanel = New JButton.jinit_JButton()
        Self.minGreenJTextField_ColorAtActionScriptConditionJPanel = New JTextField.jinit_JTextField()
        Self.colorAtActionJButton_ColorAtActionScriptConditionJPanel = New JButton.jinit_JButton()
        Self.jLabel1_ColorAtActionScriptConditionJPanel = New JLabel.jinit_JLabel()
        Self.colorAtActionJDialog_ColorAtActionScriptConditionJPanel.setMinimumSize(New Dimension.jinit_Dimension(350, 250))
        Self.titleJLabel_ColorAtActionScriptConditionJPanel.setText("              Color At Action Options            ")
        Self.locationJLabel_ColorAtActionScriptConditionJPanel.setText("Location:")
        Self.xJLabel_ColorAtActionScriptConditionJPanel.setText("X:")
        Self.yJLabel_ColorAtActionScriptConditionJPanel.setText("Y:")
        Self.colorRangeJLabel_ColorAtActionScriptConditionJPanel.setText("Color Range")
        Self.redJLabel_ColorAtActionScriptConditionJPanel.setText("Red:")
        Self.minJLabel_ColorAtActionScriptConditionJPanel.setText("Minimum")
        Self.maxJLabel_ColorAtActionScriptConditionJPanel.setText("Maximum")
        Self.greenJLabel_ColorAtActionScriptConditionJPanel.setText("Green:")
        Self.blueJLabel_ColorAtActionScriptConditionJPanel.setText("Blue:")
        Self.okJButton_ColorAtActionScriptConditionJPanel.setText("OK")
        Self.okJButton_ColorAtActionScriptConditionJPanel.addActionListener(New ColorAtActionScriptConditionJPanel_j1.jinit_ColorAtActionScriptConditionJPanel_j1(Self))
        Local colorAtActionJDialogLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.colorAtActionJDialog_ColorAtActionScriptConditionJPanel.getContentPane())
        Self.colorAtActionJDialog_ColorAtActionScriptConditionJPanel.getContentPane().setLayout(colorAtActionJDialogLayout)
        colorAtActionJDialogLayout.setHorizontalGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.TRAILING).addComponent(Self.okJButton_ColorAtActionScriptConditionJPanel).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING, False).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.blueJLabel_ColorAtActionScriptConditionJPanel).addComponent(Self.greenJLabel_ColorAtActionScriptConditionJPanel).addComponent(Self.redJLabel_ColorAtActionScriptConditionJPanel).addComponent(Self.colorRangeJLabel_ColorAtActionScriptConditionJPanel)).addGap(29, 29, 29)).addGroup(GroupLayout_S.jc().Alignment.TRAILING, colorAtActionJDialogLayout.createSequentialGroup().addComponent(Self.locationJLabel_ColorAtActionScriptConditionJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addComponent(Self.xJLabel_ColorAtActionScriptConditionJPanel).addGap(18, 18, 18))).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.minBlueJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 40, JShort_S.jc().MAX_VALUE).addComponent(Self.minGreenJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 40, JShort_S.jc().MAX_VALUE).addComponent(Self.minJLabel_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().Alignment.TRAILING, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addComponent(Self.minRedJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 40, JShort_S.jc().MAX_VALUE).addComponent(Self.colorAtXJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 40, JShort_S.jc().MAX_VALUE)).addGap(16, 16, 16))).addGap(6, 6, 6).addComponent(Self.yJLabel_ColorAtActionScriptConditionJPanel).addGap(24, 24, 24).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.TRAILING).addComponent(Self.maxJLabel_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().Alignment.LEADING, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addGroup(GroupLayout_S.jc().Alignment.LEADING, colorAtActionJDialogLayout.createSequentialGroup().addGap(1, 1, 1).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING, False).addComponent(Self.maxBlueJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().Alignment.TRAILING).addComponent(Self.maxRedJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().Alignment.TRAILING, GroupLayout_S.jc().DEFAULT_SIZE, 43, JShort_S.jc().MAX_VALUE).addComponent(Self.maxGreenJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().Alignment.TRAILING, GroupLayout_S.jc().PREFERRED_SIZE, 43, GroupLayout_S.jc().PREFERRED_SIZE))).addComponent(Self.colorAtYJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().Alignment.LEADING, GroupLayout_S.jc().DEFAULT_SIZE, 44, JShort_S.jc().MAX_VALUE)).addGap(22, 22, 22)).addGroup(GroupLayout_S.jc().Alignment.TRAILING, colorAtActionJDialogLayout.createSequentialGroup().addComponent(Self.titleJLabel_ColorAtActionScriptConditionJPanel).addGap(33, 33, 33)))))
        colorAtActionJDialogLayout.setVerticalGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(Self.titleJLabel_ColorAtActionScriptConditionJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGap(15, 15, 15).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.xJLabel_ColorAtActionScriptConditionJPanel).addComponent(Self.locationJLabel_ColorAtActionScriptConditionJPanel).addComponent(Self.colorAtXJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.yJLabel_ColorAtActionScriptConditionJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.minJLabel_ColorAtActionScriptConditionJPanel).addComponent(Self.colorRangeJLabel_ColorAtActionScriptConditionJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.minRedJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.redJLabel_ColorAtActionScriptConditionJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.greenJLabel_ColorAtActionScriptConditionJPanel).addComponent(Self.minGreenJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.blueJLabel_ColorAtActionScriptConditionJPanel).addComponent(Self.minBlueJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, 17, JShort_S.jc().MAX_VALUE).addComponent(Self.okJButton_ColorAtActionScriptConditionJPanel)).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGap(14, 14, 14).addComponent(Self.colorAtYJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.maxJLabel_ColorAtActionScriptConditionJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.maxRedJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.maxGreenJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.maxBlueJTextField_ColorAtActionScriptConditionJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE))).addContainerGap()))
        Self.setPreferredSize(New Dimension.jinit_Dimension(100, 0))
        Self.colorAtActionJButton_ColorAtActionScriptConditionJPanel.setText("Edit")
        Self.colorAtActionJButton_ColorAtActionScriptConditionJPanel.addActionListener(New ColorAtActionScriptConditionJPanel_j2.jinit_ColorAtActionScriptConditionJPanel_j2(Self))
        Self.jLabel1_ColorAtActionScriptConditionJPanel.setText("Color At:")
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.jLabel1_ColorAtActionScriptConditionJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, 15, JShort_S.jc().MAX_VALUE).addComponent(Self.colorAtActionJButton_ColorAtActionScriptConditionJPanel)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel1_ColorAtActionScriptConditionJPanel).addComponent(Self.colorAtActionJButton_ColorAtActionScriptConditionJPanel)))
    End Method
    

    Method okJButtonActionPerformed(evt:ActionEvent)
        Self.update()
        Self.getColorAtActionJDialog().setVisible(False)
    End Method
    

    Method colorAtActionJButtonActionPerformed(evt:ActionEvent)
        Self.getColorAtActionJDialog().setVisible(True)
    End Method
End Type

Type ColorAtActionScriptConditionJPanel_S
    Global jinst:ColorAtActionScriptConditionJPanel_S

    Function jc:ColorAtActionScriptConditionJPanel_S()
        If jinst = Null Then
            jinst = New ColorAtActionScriptConditionJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type ColorAtActionScriptConditionJPanel_j1 Extends ActionListener
    Field jouter:ColorAtActionScriptConditionJPanel

    Method jinit_ColorAtActionScriptConditionJPanel_j1:ColorAtActionScriptConditionJPanel_j1(jouter:ColorAtActionScriptConditionJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.okJButtonActionPerformed(evt)
            End Method
End Type

Type ColorAtActionScriptConditionJPanel_j2 Extends ActionListener
    Field jouter:ColorAtActionScriptConditionJPanel

    Method jinit_ColorAtActionScriptConditionJPanel_j2:ColorAtActionScriptConditionJPanel_j2(jouter:ColorAtActionScriptConditionJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.colorAtActionJButtonActionPerformed(evt)
            End Method
End Type

