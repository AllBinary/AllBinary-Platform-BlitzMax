' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile.actions
' juses JPanel LogUtil CommonStrings GenericProfileActions GenericProfileActionJPanel Exception JDialog JLabel JButton JTextField JScrollPane JList Dimension ActionListener ActionEvent GroupLayout JShort LayoutStyle ListSelectionListener ListSelectionEvent DefaultListModelHelper GenericProfileAction

Type GenericProfileActionsJPanel Extends JPanel
    Field logUtil_t:LogUtil
    Field commonStrings_GenericProfileActionsJPanel_t:CommonStrings
    Field genericProfileActions_GenericProfileActionsJPanel_t:GenericProfileActions
    Field genericProfileActionJPanel_GenericProfileActionsJPanel_t:GenericProfileActionJPanel
    Field blankGenericProfileActionJPanel_GenericProfileActionsJPanel:JPanel
    Field deleteActionJButton_GenericProfileActionsJPanel:JButton
    Field genericProfileActionsJList_GenericProfileActionsJPanel:JList
    Field genericProfileActionsJPanel_GenericProfileActionsJPanel:JPanel
    Field genericProfileActionsJScrollPane_GenericProfileActionsJPanel:JScrollPane
    Field newActionJButton_GenericProfileActionsJPanel:JButton
    Field newProfileActionJDialog_GenericProfileActionsJPanel:JDialog
    Field newProfileActionJLabel_GenericProfileActionsJPanel:JLabel
    Field newProfileActionJTextField_GenericProfileActionsJPanel:JTextField
    Field okNewProfileActionJButton_GenericProfileActionsJPanel:JButton
    Field saveJButton_GenericProfileActionsJPanel:JButton

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GenericProfileActionsJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_GenericProfileActionsJPanel_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_GenericProfileActionsJPanel:GenericProfileActionsJPanel()
        Self.jinit_JPanel()
        Self.jfields_GenericProfileActionsJPanel()
        Self.initComponents()
        Return Self
    End Method
    

    Method initComponents()
        Self.newProfileActionJDialog_GenericProfileActionsJPanel = New JDialog.jinit_JDialog()
        Self.newProfileActionJLabel_GenericProfileActionsJPanel = New JLabel.jinit_JLabel()
        Self.okNewProfileActionJButton_GenericProfileActionsJPanel = New JButton.jinit_JButton()
        Self.newProfileActionJTextField_GenericProfileActionsJPanel = New JTextField.jinit_JTextField()
        Self.genericProfileActionsJPanel_GenericProfileActionsJPanel = New JPanel.jinit_JPanel()
        Self.genericProfileActionsJScrollPane_GenericProfileActionsJPanel = New JScrollPane.jinit_JScrollPane()
        Self.genericProfileActionsJList_GenericProfileActionsJPanel = New JList.jinit_JList()
        Self.newActionJButton_GenericProfileActionsJPanel = New JButton.jinit_JButton()
        Self.deleteActionJButton_GenericProfileActionsJPanel = New JButton.jinit_JButton()
        Self.saveJButton_GenericProfileActionsJPanel = New JButton.jinit_JButton()
        Self.blankGenericProfileActionJPanel_GenericProfileActionsJPanel = New JPanel.jinit_JPanel()
        Self.newProfileActionJDialog_GenericProfileActionsJPanel.setMinimumSize(New Dimension.jinit_Dimension(250, 150))
        Self.newProfileActionJDialog_GenericProfileActionsJPanel.setResizable(False)
        Self.newProfileActionJLabel_GenericProfileActionsJPanel.setText("New Action Name")
        Self.okNewProfileActionJButton_GenericProfileActionsJPanel.setText("Ok")
        Self.okNewProfileActionJButton_GenericProfileActionsJPanel.addActionListener(New GenericProfileActionsJPanel_j1.jinit_GenericProfileActionsJPanel_j1(Self))
        Local newProfileActionJDialogLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.newProfileActionJDialog_GenericProfileActionsJPanel.getContentPane())
        Self.newProfileActionJDialog_GenericProfileActionsJPanel.getContentPane().setLayout(newProfileActionJDialogLayout)
        newProfileActionJDialogLayout.setHorizontalGroup(newProfileActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGroup(newProfileActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGap(93, 93, 93).addComponent(Self.okNewProfileActionJButton_GenericProfileActionsJPanel)).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGap(75, 75, 75).addComponent(Self.newProfileActionJLabel_GenericProfileActionsJPanel)).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGap(29, 29, 29).addComponent(Self.newProfileActionJTextField_GenericProfileActionsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 178, GroupLayout_S.jc().PREFERRED_SIZE))).addContainerGap(34, JShort_S.jc().MAX_VALUE)))
        newProfileActionJDialogLayout.setVerticalGroup(newProfileActionJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(GroupLayout_S.jc().Alignment.TRAILING, newProfileActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(Self.newProfileActionJLabel_GenericProfileActionsJPanel).addGap(21, 21, 21).addComponent(Self.newProfileActionJTextField_GenericProfileActionsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, 20, JShort_S.jc().MAX_VALUE).addComponent(Self.okNewProfileActionJButton_GenericProfileActionsJPanel).addContainerGap()))
        Self.genericProfileActionsJPanel_GenericProfileActionsJPanel.setPreferredSize(New Dimension.jinit_Dimension(10000, 10000))
        Self.genericProfileActionsJList_GenericProfileActionsJPanel.addListSelectionListener(New GenericProfileActionsJPanel_j2.jinit_GenericProfileActionsJPanel_j2(Self))
        Self.genericProfileActionsJScrollPane_GenericProfileActionsJPanel.setViewportView(Self.genericProfileActionsJList_GenericProfileActionsJPanel)
        Self.newActionJButton_GenericProfileActionsJPanel.setText("New")
        Self.newActionJButton_GenericProfileActionsJPanel.addActionListener(New GenericProfileActionsJPanel_j3.jinit_GenericProfileActionsJPanel_j3(Self))
        Self.deleteActionJButton_GenericProfileActionsJPanel.setText("Delete")
        Self.deleteActionJButton_GenericProfileActionsJPanel.addActionListener(New GenericProfileActionsJPanel_j4.jinit_GenericProfileActionsJPanel_j4(Self))
        Self.saveJButton_GenericProfileActionsJPanel.setText("Save")
        Self.saveJButton_GenericProfileActionsJPanel.addActionListener(New GenericProfileActionsJPanel_j5.jinit_GenericProfileActionsJPanel_j5(Self))
        Self.blankGenericProfileActionJPanel_GenericProfileActionsJPanel.setMinimumSize(New Dimension.jinit_Dimension(500, 300))
        Local blankGenericProfileActionJPanelLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.blankGenericProfileActionJPanel_GenericProfileActionsJPanel)
        Self.blankGenericProfileActionJPanel_GenericProfileActionsJPanel.setLayout(blankGenericProfileActionJPanelLayout)
        blankGenericProfileActionJPanelLayout.setHorizontalGroup(blankGenericProfileActionJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 500, JShort_S.jc().MAX_VALUE))
        blankGenericProfileActionJPanelLayout.setVerticalGroup(blankGenericProfileActionJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 296, JShort_S.jc().MAX_VALUE))
        Local genericProfileActionsJPanelLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.genericProfileActionsJPanel_GenericProfileActionsJPanel)
        Self.genericProfileActionsJPanel_GenericProfileActionsJPanel.setLayout(genericProfileActionsJPanelLayout)
        genericProfileActionsJPanelLayout.setHorizontalGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(genericProfileActionsJPanelLayout.createSequentialGroup().addComponent(Self.genericProfileActionsJScrollPane_GenericProfileActionsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 95, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.blankGenericProfileActionJPanel_GenericProfileActionsJPanel, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)).addGroup(genericProfileActionsJPanelLayout.createSequentialGroup().addComponent(Self.newActionJButton_GenericProfileActionsJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.deleteActionJButton_GenericProfileActionsJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.saveJButton_GenericProfileActionsJPanel).addContainerGap()))
        genericProfileActionsJPanelLayout.setVerticalGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(genericProfileActionsJPanelLayout.createSequentialGroup().addGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.newActionJButton_GenericProfileActionsJPanel).addComponent(Self.deleteActionJButton_GenericProfileActionsJPanel).addComponent(Self.saveJButton_GenericProfileActionsJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING, False).addComponent(Self.blankGenericProfileActionJPanel_GenericProfileActionsJPanel, 0, 296, JShort_S.jc().MAX_VALUE).addComponent(Self.genericProfileActionsJScrollPane_GenericProfileActionsJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 296, JShort_S.jc().MAX_VALUE)).addContainerGap(GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.genericProfileActionsJPanel_GenericProfileActionsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 596, GroupLayout_S.jc().PREFERRED_SIZE).addContainerGap(GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.genericProfileActionsJPanel_GenericProfileActionsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 336, GroupLayout_S.jc().PREFERRED_SIZE))
    End Method
    

    Method setModel()
        Local defaultListModelHelper_l:DefaultListModelHelper = Self.getGenericProfileActions().getDefaultListModelHelper()
        If defaultListModelHelper_l.getListModel().getSize() > 0 Then
            Self.genericProfileActionsJList_GenericProfileActionsJPanel.setModel(defaultListModelHelper_l.getListModel())
        End If
    End Method
    

    Method saveJButtonActionPerformed(evt:ActionEvent)
        Try
            Self.getGenericProfileActions().save()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_GenericProfileActionsJPanel_t.EXCEPTION, Self, "saveJButtonActionPerformed", e)
        End Try
    End Method
    

    Method updateProfileActionUI(profileActionNameString:String)
        Self.blankGenericProfileActionJPanel_GenericProfileActionsJPanel.removeAll()
        If profileActionNameString <> Null Then
            Local genericProfileAction_l:GenericProfileAction = Self.getGenericProfileActions().getAction(profileActionNameString)
            Self.setGenericProfileActionJPanel(New GenericProfileActionJPanel.jinit_GenericProfileActionJPanel())
            Self.getGenericProfileActionJPanel().setGenericProfileAction(genericProfileAction_l)
            Self.getGenericProfileActionJPanel().updateProfileActionUI()
            Local layout:GroupLayout = GroupLayout(Self.blankGenericProfileActionJPanel_GenericProfileActionsJPanel.getLayout())
            layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 395, JShort_S.jc().MAX_VALUE).addComponent(Self.getGenericProfileActionJPanel(), GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE))
            layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 256, JShort_S.jc().MAX_VALUE).addComponent(Self.getGenericProfileActionJPanel(), GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE))
            Self.logUtil_t.putF("Setting Configuration Profile Actions JPanel", Self, "genericProfileActionsJListValueChanged")
        End If
    End Method
    

    Method genericProfileActionsJListValueChanged(evt:ListSelectionEvent)
        Try
            Local profileActionNameString:String = String(Self.genericProfileActionsJList_GenericProfileActionsJPanel.getSelectedValue())
            Self.updateProfileActionUI(profileActionNameString)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_GenericProfileActionsJPanel_t.EXCEPTION, Self, "genericProfileActionsJListValueChanged", e)
        End Try
    End Method
    

    Method okNewProfileActionJButtonActionPerformed(evt:ActionEvent)
        Try
            Local newActionName:String = Self.newProfileActionJTextField_GenericProfileActionsJPanel.getText()
            Self.getGenericProfileActions().add(newActionName)
            Self.setModel()
            Self.genericProfileActionsJList_GenericProfileActionsJPanel.setSelectedValue(newActionName, True)
            Self.newProfileActionJDialog_GenericProfileActionsJPanel.setVisible(False)
            Self.updateProfileActionUI(newActionName)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_GenericProfileActionsJPanel_t.EXCEPTION, Self, "okNewProfileActionJButtonActionPerformed", e)
        End Try
    End Method
    

    Method deleteActionJButtonActionPerformed(evt:ActionEvent)
        Try
            Local anyType:Object[] = Self.genericProfileActionsJList_GenericProfileActionsJPanel.getSelectedValues()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < anyType.Length
                Local nextSelectedValueString:String = String(anyType[index])
                Self.getGenericProfileActions().remove(nextSelectedValueString)
                    index :+ 1
                Wend
            End If
            Self.selectFirstElement()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_GenericProfileActionsJPanel_t.EXCEPTION, Self, "deleteActionJButtonActionPerformed", e)
        End Try
    End Method
    

    Method selectFirstElement()
        Self.setModel()
        If Self.genericProfileActionsJList_GenericProfileActionsJPanel.getModel().getSize() > 0 Then
            Self.genericProfileActionsJList_GenericProfileActionsJPanel.setSelectedValue(Self.genericProfileActionsJList_GenericProfileActionsJPanel.getModel().getElementAt(0), True)
            Self.updateProfileActionUI(String(Self.genericProfileActionsJList_GenericProfileActionsJPanel.getModel().getElementAt(0)))
        Else
            Self.blankGenericProfileActionJPanel_GenericProfileActionsJPanel.removeAll()
            Self.blankGenericProfileActionJPanel_GenericProfileActionsJPanel.repaint()
        End If
    End Method
    

    Method getGenericProfileActionJPanel:GenericProfileActionJPanel()
        Return Self.genericProfileActionJPanel_GenericProfileActionsJPanel_t
    End Method
    

    Method setGenericProfileActionJPanel(genericProfileActionJPanel_l:GenericProfileActionJPanel)
        Self.genericProfileActionJPanel_GenericProfileActionsJPanel_t = genericProfileActionJPanel_l
    End Method
    

    Method getGenericProfileActions:GenericProfileActions()
        Return Self.genericProfileActions_GenericProfileActionsJPanel_t
    End Method
    

    Method setGenericProfileActions(genericProfileActions_l:GenericProfileActions)
        Self.genericProfileActions_GenericProfileActionsJPanel_t = genericProfileActions_l
    End Method
    

    Method newActionJButtonActionPerformed(evt:ActionEvent)
        Self.newProfileActionJDialog_GenericProfileActionsJPanel.setVisible(True)
    End Method
End Type

Type GenericProfileActionsJPanel_S
    Global jinst:GenericProfileActionsJPanel_S

    Function jc:GenericProfileActionsJPanel_S()
        If jinst = Null Then
            jinst = New GenericProfileActionsJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type GenericProfileActionsJPanel_j1 Extends ActionListener
    Field jouter:GenericProfileActionsJPanel

    Method jinit_GenericProfileActionsJPanel_j1:GenericProfileActionsJPanel_j1(jouter:GenericProfileActionsJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.okNewProfileActionJButtonActionPerformed(evt)
            End Method
End Type

Type GenericProfileActionsJPanel_j2 Extends ListSelectionListener
    Field jouter:GenericProfileActionsJPanel

    Method jinit_GenericProfileActionsJPanel_j2:GenericProfileActionsJPanel_j2(jouter:GenericProfileActionsJPanel)
        Self.jouter = jouter
        Self.jinit_ListSelectionListener()
        Return Self
    End Method


            Method valueChanged(evt:ListSelectionEvent)
                Self.jouter.genericProfileActionsJListValueChanged(evt)
            End Method
End Type

Type GenericProfileActionsJPanel_j3 Extends ActionListener
    Field jouter:GenericProfileActionsJPanel

    Method jinit_GenericProfileActionsJPanel_j3:GenericProfileActionsJPanel_j3(jouter:GenericProfileActionsJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.newActionJButtonActionPerformed(evt)
            End Method
End Type

Type GenericProfileActionsJPanel_j4 Extends ActionListener
    Field jouter:GenericProfileActionsJPanel

    Method jinit_GenericProfileActionsJPanel_j4:GenericProfileActionsJPanel_j4(jouter:GenericProfileActionsJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.deleteActionJButtonActionPerformed(evt)
            End Method
End Type

Type GenericProfileActionsJPanel_j5 Extends ActionListener
    Field jouter:GenericProfileActionsJPanel

    Method jinit_GenericProfileActionsJPanel_j5:GenericProfileActionsJPanel_j5(jouter:GenericProfileActionsJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.saveJButtonActionPerformed(evt)
            End Method
End Type

