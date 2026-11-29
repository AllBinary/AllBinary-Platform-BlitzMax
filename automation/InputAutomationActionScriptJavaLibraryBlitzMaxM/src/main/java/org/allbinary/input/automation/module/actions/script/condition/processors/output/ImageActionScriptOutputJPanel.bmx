' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.actions.script.condition.processors.output
' juses JPanel LogUtil CommonStrings ImageActionScriptOutputInterface Exception ImageTypes BasicArrayList InputImageType DefaultListModel JDialog JLabel JButton JCheckBox JScrollPane JList Dimension ActionListener ActionEvent BorderFactory Insets AbstractListModel GroupLayout JShort LayoutStyle

Type ImageActionScriptOutputJPanel Extends JPanel
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field capturedImageActionScriptOutputInterface_ImageActionScriptOutputJPanel:ImageActionScriptOutputInterface
    Field capturedImageActionJButton_ImageActionScriptOutputJPanel:JButton
    Field capturedImageActionJDialog_ImageActionScriptOutputJPanel:JDialog
    Field displayJCheckBox_ImageActionScriptOutputJPanel:JCheckBox
    Field itemTypesJList_ImageActionScriptOutputJPanel:JList
    Field jLabel1_ImageActionScriptOutputJPanel:JLabel
    Field jScrollPane1_ImageActionScriptOutputJPanel:JScrollPane
    Field okJButton_ImageActionScriptOutputJPanel:JButton
    Field saveJCheckBox_ImageActionScriptOutputJPanel:JCheckBox
    Field titleJLabel_ImageActionScriptOutputJPanel:JLabel

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageActionScriptOutputJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_ImageActionScriptOutputJPanel:ImageActionScriptOutputJPanel(capturedImageActionScriptOutputInterface:ImageActionScriptOutputInterface)
        Self.jinit_JPanel()
        Self.jfields_ImageActionScriptOutputJPanel()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        Self.initComponents()
        Self.capturedImageActionScriptOutputInterface_ImageActionScriptOutputJPanel = capturedImageActionScriptOutputInterface
        Self.set()
        Return Self
    End Method
    

    Method set()
        Self.setImageTypeJlistModel()
        Local imageTypes_l:ImageTypes = Self.capturedImageActionScriptOutputInterface_ImageActionScriptOutputJPanel.getImageTypes()
        Local vector:BasicArrayList = imageTypes_l.getVector()
        Local selectedArray:Int[] = New Int[vector.size()]
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local imageType:InputImageType = InputImageType(vector.get(index))
            selectedArray[JR.postAddI(index, 1)] = imageType.getIndex()
                index :+ 1
            Wend
        End If
        Self.itemTypesJList_ImageActionScriptOutputJPanel.setSelectedIndices(selectedArray)
        If Self.capturedImageActionScriptOutputInterface_ImageActionScriptOutputJPanel.isSaved() Then
            Self.saveJCheckBox_ImageActionScriptOutputJPanel.setSelected(True)
        End If
        If Self.capturedImageActionScriptOutputInterface_ImageActionScriptOutputJPanel.isSaved() Then
            Self.displayJCheckBox_ImageActionScriptOutputJPanel.setSelected(True)
        End If
        Self.capturedImageActionScriptOutputInterface_ImageActionScriptOutputJPanel.log()
    End Method
    

    Method update()
        Local anyType:Object[] = Self.itemTypesJList_ImageActionScriptOutputJPanel.getSelectedValues()
        Local imageTypes_l:ImageTypes = ImageTypes_S.valueOf(anyType)
        Self.capturedImageActionScriptOutputInterface_ImageActionScriptOutputJPanel.setImageTypes(imageTypes_l)
        If Self.saveJCheckBox_ImageActionScriptOutputJPanel.isSelected() Then
            Self.capturedImageActionScriptOutputInterface_ImageActionScriptOutputJPanel.setSaved(True)
        Else
            Self.capturedImageActionScriptOutputInterface_ImageActionScriptOutputJPanel.setSaved(False)
        End If
        If Self.displayJCheckBox_ImageActionScriptOutputJPanel.isSelected() Then
            Self.capturedImageActionScriptOutputInterface_ImageActionScriptOutputJPanel.setDisplay(True)
        Else
            Self.capturedImageActionScriptOutputInterface_ImageActionScriptOutputJPanel.setDisplay(False)
        End If
        Self.capturedImageActionScriptOutputInterface_ImageActionScriptOutputJPanel.log()
    End Method
    

    Method setImageTypeJlistModel()
        Local defaultListModel_l:DefaultListModel = New DefaultListModel.jinit_DefaultListModel()
        Local vector:BasicArrayList = InputImageType_S.getAllAsVector()
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local imageType:InputImageType = InputImageType(vector.get(index))
            defaultListModel_l.addElement(imageType.getName())
                index :+ 1
            Wend
        End If
        Self.itemTypesJList_ImageActionScriptOutputJPanel.setModel(defaultListModel_l)
    End Method
    

    Method getCapturedImageActionJDialog:JDialog()
        Return Self.capturedImageActionJDialog_ImageActionScriptOutputJPanel
    End Method
    

    Method setCapturedImageActionJDialog(capturedImageActionJDialog:JDialog)
        Self.capturedImageActionJDialog_ImageActionScriptOutputJPanel = capturedImageActionJDialog
    End Method
    

    Method initComponents()
        Self.capturedImageActionJDialog_ImageActionScriptOutputJPanel = New JDialog.jinit_JDialog()
        Self.titleJLabel_ImageActionScriptOutputJPanel = New JLabel.jinit_JLabel()
        Self.okJButton_ImageActionScriptOutputJPanel = New JButton.jinit_JButton()
        Self.saveJCheckBox_ImageActionScriptOutputJPanel = New JCheckBox.jinit_JCheckBox()
        Self.displayJCheckBox_ImageActionScriptOutputJPanel = New JCheckBox.jinit_JCheckBox()
        Self.jScrollPane1_ImageActionScriptOutputJPanel = New JScrollPane.jinit_JScrollPane()
        Self.itemTypesJList_ImageActionScriptOutputJPanel = New JList.jinit_JList()
        Self.capturedImageActionJButton_ImageActionScriptOutputJPanel = New JButton.jinit_JButton()
        Self.jLabel1_ImageActionScriptOutputJPanel = New JLabel.jinit_JLabel()
        Self.capturedImageActionJDialog_ImageActionScriptOutputJPanel.setMinimumSize(New Dimension.jinit_Dimension(250, 250))
        Self.titleJLabel_ImageActionScriptOutputJPanel.setText("Image Output Options")
        Self.okJButton_ImageActionScriptOutputJPanel.setText("OK")
        Self.okJButton_ImageActionScriptOutputJPanel.addActionListener(New ImageActionScriptOutputJPanel_j1.jinit_ImageActionScriptOutputJPanel_j1(Self))
        Self.saveJCheckBox_ImageActionScriptOutputJPanel.setText("Save To File")
        Self.saveJCheckBox_ImageActionScriptOutputJPanel.setBorder(BorderFactory_S.createEmptyBorder(0, 0, 0, 0))
        Self.saveJCheckBox_ImageActionScriptOutputJPanel.setMargin(New Insets.jinit_Insets(0, 0, 0, 0))
        Self.displayJCheckBox_ImageActionScriptOutputJPanel.setText("Display")
        Self.displayJCheckBox_ImageActionScriptOutputJPanel.setBorder(BorderFactory_S.createEmptyBorder(0, 0, 0, 0))
        Self.displayJCheckBox_ImageActionScriptOutputJPanel.setMargin(New Insets.jinit_Insets(0, 0, 0, 0))
        Self.displayJCheckBox_ImageActionScriptOutputJPanel.addActionListener(New ImageActionScriptOutputJPanel_j2.jinit_ImageActionScriptOutputJPanel_j2(Self))
        Self.itemTypesJList_ImageActionScriptOutputJPanel.setModel(New ImageActionScriptOutputJPanel_j3.jinit_ImageActionScriptOutputJPanel_j3(Self))
        Self.jScrollPane1_ImageActionScriptOutputJPanel.setViewportView(Self.itemTypesJList_ImageActionScriptOutputJPanel)
        Local capturedImageActionJDialogLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.capturedImageActionJDialog_ImageActionScriptOutputJPanel.getContentPane())
        Self.capturedImageActionJDialog_ImageActionScriptOutputJPanel.getContentPane().setLayout(capturedImageActionJDialogLayout)
        capturedImageActionJDialogLayout.setHorizontalGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addGap(61, 61, 61).addComponent(Self.titleJLabel_ImageActionScriptOutputJPanel)).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.displayJCheckBox_ImageActionScriptOutputJPanel).addComponent(Self.saveJCheckBox_ImageActionScriptOutputJPanel, GroupLayout_S.jc().Alignment.TRAILING)).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addGap(84, 84, 84).addComponent(Self.okJButton_ImageActionScriptOutputJPanel)))).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(Self.jScrollPane1_ImageActionScriptOutputJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 216, JShort_S.jc().MAX_VALUE))).addContainerGap()))
        capturedImageActionJDialogLayout.setVerticalGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addComponent(Self.titleJLabel_ImageActionScriptOutputJPanel).addGap(5, 5, 5).addComponent(Self.jScrollPane1_ImageActionScriptOutputJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 105, JShort_S.jc().MAX_VALUE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.saveJCheckBox_ImageActionScriptOutputJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.displayJCheckBox_ImageActionScriptOutputJPanel).addGap(9, 9, 9).addComponent(Self.okJButton_ImageActionScriptOutputJPanel).addContainerGap()))
        Self.setMinimumSize(New Dimension.jinit_Dimension(100, 0))
        Self.capturedImageActionJButton_ImageActionScriptOutputJPanel.setText("Edit")
        Self.capturedImageActionJButton_ImageActionScriptOutputJPanel.addActionListener(New ImageActionScriptOutputJPanel_j4.jinit_ImageActionScriptOutputJPanel_j4(Self))
        Self.jLabel1_ImageActionScriptOutputJPanel.setText("Capture Image:")
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.jLabel1_ImageActionScriptOutputJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addComponent(Self.capturedImageActionJButton_ImageActionScriptOutputJPanel)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel1_ImageActionScriptOutputJPanel).addComponent(Self.capturedImageActionJButton_ImageActionScriptOutputJPanel)))
    End Method
    

    Method displayJCheckBoxActionPerformed(evt:ActionEvent)
    End Method
    

    Method okJButtonActionPerformed(evt:ActionEvent)
        Self.update()
        Self.getCapturedImageActionJDialog().setVisible(False)
    End Method
    

    Method capturedImageActionJButtonActionPerformed(evt:ActionEvent)
        Self.getCapturedImageActionJDialog().setVisible(True)
    End Method
End Type

Type ImageActionScriptOutputJPanel_S
    Global jinst:ImageActionScriptOutputJPanel_S

    Function jc:ImageActionScriptOutputJPanel_S()
        If jinst = Null Then
            jinst = New ImageActionScriptOutputJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type ImageActionScriptOutputJPanel_j1 Extends ActionListener
    Field jouter:ImageActionScriptOutputJPanel

    Method jinit_ImageActionScriptOutputJPanel_j1:ImageActionScriptOutputJPanel_j1(jouter:ImageActionScriptOutputJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.okJButtonActionPerformed(evt)
            End Method
End Type

Type ImageActionScriptOutputJPanel_j2 Extends ActionListener
    Field jouter:ImageActionScriptOutputJPanel

    Method jinit_ImageActionScriptOutputJPanel_j2:ImageActionScriptOutputJPanel_j2(jouter:ImageActionScriptOutputJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.displayJCheckBoxActionPerformed(evt)
            End Method
End Type

Type ImageActionScriptOutputJPanel_j3 Extends AbstractListModel
    Field jouter:ImageActionScriptOutputJPanel
    Field strings:String[]

    Method jinit_ImageActionScriptOutputJPanel_j3:ImageActionScriptOutputJPanel_j3(jouter:ImageActionScriptOutputJPanel)
        Self.jouter = jouter
        Self.jinit_AbstractListModel()
            Self.strings = [String("Item 1"), String("Item 2"), String("Item 3"), String("Item 4"), String("Item 5")]
        Return Self
    End Method


            Method getSize:Int()
                Return strings.Length
            End Method


            Method getElementAt:Object(i:Int)
                Return strings[i]
            End Method
End Type

Type ImageActionScriptOutputJPanel_j4 Extends ActionListener
    Field jouter:ImageActionScriptOutputJPanel

    Method jinit_ImageActionScriptOutputJPanel_j4:ImageActionScriptOutputJPanel_j4(jouter:ImageActionScriptOutputJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.capturedImageActionJButtonActionPerformed(evt)
            End Method
End Type

