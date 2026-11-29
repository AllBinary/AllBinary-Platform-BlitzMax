' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration
' juses JPanel GenericModuleConfigurationInterface LogUtil StringUtil CommonStrings GenericProfiles GenericProfile Exception JDialog JButton JLabel JTextField ButtonGroup JTabbedPane JScrollPane JList JRadioButton JCheckBox Dimension ActionListener ActionEvent GroupLayout JShort GridLayout ListSelectionListener ListSelectionEvent BorderFactory Insets LayoutStyle GenericProfileDataWorkerType GenericProfileActionsJPanel GenericProfileActions BasicArrayList

Type GenericModuleConfigurationJPanel Extends JPanel Implements GenericModuleConfigurationInterface
    Field logUtil_t:LogUtil
    Field stringUtil_GenericModuleConfigurationJPanel_t:StringUtil
    Field commonStrings_GenericModuleConfigurationJPanel_t:CommonStrings
    Field genericProfiles_GenericModuleConfigurationJPanel_t:GenericProfiles
    Field selectedGenericProfile_GenericModuleConfigurationJPanel:GenericProfile
    Field blankGenericProfileActionsJPanel_GenericModuleConfigurationJPanel:JPanel
    Field buttonGroup2_GenericModuleConfigurationJPanel:ButtonGroup
    Field captureComparisonJCheckBox_GenericModuleConfigurationJPanel:JCheckBox
    Field captureMotionAnalysisJCheckBox_GenericModuleConfigurationJPanel:JCheckBox
    Field deleteProfileJButton_GenericModuleConfigurationJPanel:JButton
    Field genericJTabbedPane_GenericModuleConfigurationJPanel:JTabbedPane
    Field genericProfilesJList_GenericModuleConfigurationJPanel:JList
    Field genericProfilesJPanel_GenericModuleConfigurationJPanel:JPanel
    Field genericProfilesJScrollPane_GenericModuleConfigurationJPanel:JScrollPane
    Field jLabel1_GenericModuleConfigurationJPanel:JLabel
    Field jLabel2_GenericModuleConfigurationJPanel:JLabel
    Field jLabel3_GenericModuleConfigurationJPanel:JLabel
    Field jPanel1_GenericModuleConfigurationJPanel:JPanel
    Field newProfileJButton_GenericModuleConfigurationJPanel:JButton
    Field newProfileJDialog_GenericModuleConfigurationJPanel:JDialog
    Field newProfileNameJLabel_GenericModuleConfigurationJPanel:JLabel
    Field newProfileNameJTextField_GenericModuleConfigurationJPanel:JTextField
    Field okNewProfileJButton_GenericModuleConfigurationJPanel:JButton
    Field savedCaptureJRadioButton_GenericModuleConfigurationJPanel:JRadioButton
    Field screenCaptureJRadioButton_GenericModuleConfigurationJPanel:JRadioButton

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GenericModuleConfigurationJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.stringUtil_GenericModuleConfigurationJPanel_t = StringUtil_S.getInstance()
        Self.commonStrings_GenericModuleConfigurationJPanel_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_GenericModuleConfigurationJPanel:GenericModuleConfigurationJPanel()
        Self.jinit_JPanel()
        Self.jfields_GenericModuleConfigurationJPanel()
        Self.initComponents()
        Self.setGenericProfiles(New GenericProfiles.jinit_GenericProfiles(GenericProfiles_S.jc().DEFAULT_FILE))
        Self.selectFirstElement()
        Return Self
    End Method
    

    Method initComponents()
        Self.newProfileJDialog_GenericModuleConfigurationJPanel = New JDialog.jinit_JDialog()
        Self.okNewProfileJButton_GenericModuleConfigurationJPanel = New JButton.jinit_JButton()
        Self.newProfileNameJLabel_GenericModuleConfigurationJPanel = New JLabel.jinit_JLabel()
        Self.newProfileNameJTextField_GenericModuleConfigurationJPanel = New JTextField.jinit_JTextField()
        Self.buttonGroup2_GenericModuleConfigurationJPanel = New ButtonGroup.jinit_ButtonGroup()
        Self.genericJTabbedPane_GenericModuleConfigurationJPanel = New JTabbedPane.jinit_JTabbedPane()
        Self.genericProfilesJPanel_GenericModuleConfigurationJPanel = New JPanel.jinit_JPanel()
        Self.genericProfilesJScrollPane_GenericModuleConfigurationJPanel = New JScrollPane.jinit_JScrollPane()
        Self.genericProfilesJList_GenericModuleConfigurationJPanel = New JList.jinit_JList()
        Self.newProfileJButton_GenericModuleConfigurationJPanel = New JButton.jinit_JButton()
        Self.deleteProfileJButton_GenericModuleConfigurationJPanel = New JButton.jinit_JButton()
        Self.jPanel1_GenericModuleConfigurationJPanel = New JPanel.jinit_JPanel()
        Self.screenCaptureJRadioButton_GenericModuleConfigurationJPanel = New JRadioButton.jinit_JRadioButton()
        Self.jLabel1_GenericModuleConfigurationJPanel = New JLabel.jinit_JLabel()
        Self.jLabel2_GenericModuleConfigurationJPanel = New JLabel.jinit_JLabel()
        Self.savedCaptureJRadioButton_GenericModuleConfigurationJPanel = New JRadioButton.jinit_JRadioButton()
        Self.captureMotionAnalysisJCheckBox_GenericModuleConfigurationJPanel = New JCheckBox.jinit_JCheckBox()
        Self.captureComparisonJCheckBox_GenericModuleConfigurationJPanel = New JCheckBox.jinit_JCheckBox()
        Self.jLabel3_GenericModuleConfigurationJPanel = New JLabel.jinit_JLabel()
        Self.blankGenericProfileActionsJPanel_GenericModuleConfigurationJPanel = New JPanel.jinit_JPanel()
        Self.newProfileJDialog_GenericModuleConfigurationJPanel.setMinimumSize(New Dimension.jinit_Dimension(250, 150))
        Self.newProfileJDialog_GenericModuleConfigurationJPanel.setResizable(False)
        Self.okNewProfileJButton_GenericModuleConfigurationJPanel.setText("Ok")
        Self.okNewProfileJButton_GenericModuleConfigurationJPanel.addActionListener(New GenericModuleConfigurationJPanel_j1.jinit_GenericModuleConfigurationJPanel_j1(Self))
        Self.newProfileNameJLabel_GenericModuleConfigurationJPanel.setText("New Profile Name")
        Local newProfileJDialogLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.newProfileJDialog_GenericModuleConfigurationJPanel.getContentPane())
        Self.newProfileJDialog_GenericModuleConfigurationJPanel.getContentPane().setLayout(newProfileJDialogLayout)
        newProfileJDialogLayout.setHorizontalGroup(newProfileJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(newProfileJDialogLayout.createSequentialGroup().addGroup(newProfileJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(80, 80, 80).addComponent(Self.newProfileNameJLabel_GenericModuleConfigurationJPanel)).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(30, 30, 30).addComponent(Self.newProfileNameJTextField_GenericModuleConfigurationJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 180, GroupLayout_S.jc().PREFERRED_SIZE)).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(100, 100, 100).addComponent(Self.okNewProfileJButton_GenericModuleConfigurationJPanel))).addContainerGap(35, JShort_S.jc().MAX_VALUE)))
        newProfileJDialogLayout.setVerticalGroup(newProfileJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(10, 10, 10).addComponent(Self.newProfileNameJLabel_GenericModuleConfigurationJPanel).addGap(16, 16, 16).addComponent(Self.newProfileNameJTextField_GenericModuleConfigurationJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addGap(20, 20, 20).addComponent(Self.okNewProfileJButton_GenericModuleConfigurationJPanel)))
        Self.setLayout(New GridLayout.jinit_GridLayout(1, 0))
        Self.setMinimumSize(New Dimension.jinit_Dimension(400, 300))
        Self.setPreferredSize(New Dimension.jinit_Dimension(700, 700))
        Self.genericJTabbedPane_GenericModuleConfigurationJPanel.setToolTipText(Self.stringUtil_GenericModuleConfigurationJPanel_t.EMPTY_STRING)
        Self.genericJTabbedPane_GenericModuleConfigurationJPanel.setMinimumSize(New Dimension.jinit_Dimension(800, 600))
        Self.genericProfilesJPanel_GenericModuleConfigurationJPanel.setMinimumSize(New Dimension.jinit_Dimension(400, 300))
        Self.genericProfilesJPanel_GenericModuleConfigurationJPanel.setPreferredSize(New Dimension.jinit_Dimension(0, 0))
        Self.genericProfilesJList_GenericModuleConfigurationJPanel.addListSelectionListener(New GenericModuleConfigurationJPanel_j2.jinit_GenericModuleConfigurationJPanel_j2(Self))
        Self.genericProfilesJScrollPane_GenericModuleConfigurationJPanel.setViewportView(Self.genericProfilesJList_GenericModuleConfigurationJPanel)
        Self.newProfileJButton_GenericModuleConfigurationJPanel.setText("New")
        Self.newProfileJButton_GenericModuleConfigurationJPanel.setToolTipText("Creates a new profile")
        Self.newProfileJButton_GenericModuleConfigurationJPanel.addActionListener(New GenericModuleConfigurationJPanel_j3.jinit_GenericModuleConfigurationJPanel_j3(Self))
        Self.deleteProfileJButton_GenericModuleConfigurationJPanel.setText("Delete")
        Self.deleteProfileJButton_GenericModuleConfigurationJPanel.setToolTipText("Deletes the selected profile")
        Self.deleteProfileJButton_GenericModuleConfigurationJPanel.addActionListener(New GenericModuleConfigurationJPanel_j4.jinit_GenericModuleConfigurationJPanel_j4(Self))
        Self.jPanel1_GenericModuleConfigurationJPanel.setPreferredSize(New Dimension.jinit_Dimension(1000, 100))
        Self.screenCaptureJRadioButton_GenericModuleConfigurationJPanel.setText("Screen Captures")
        Self.screenCaptureJRadioButton_GenericModuleConfigurationJPanel.setToolTipText("Records the screen into memory for logical processing")
        Self.screenCaptureJRadioButton_GenericModuleConfigurationJPanel.setBorder(BorderFactory_S.createEmptyBorder(0, 0, 0, 0))
        Self.screenCaptureJRadioButton_GenericModuleConfigurationJPanel.setMargin(New Insets.jinit_Insets(0, 0, 0, 0))
        Self.screenCaptureJRadioButton_GenericModuleConfigurationJPanel.addActionListener(New GenericModuleConfigurationJPanel_j5.jinit_GenericModuleConfigurationJPanel_j5(Self))
        Self.jLabel1_GenericModuleConfigurationJPanel.setText("Profile Options")
        Self.jLabel2_GenericModuleConfigurationJPanel.setText("Process From:")
        Self.savedCaptureJRadioButton_GenericModuleConfigurationJPanel.setText("Saved Images")
        Self.savedCaptureJRadioButton_GenericModuleConfigurationJPanel.setToolTipText("Loads images from files for logical processing.  Usually for debugging your profile actions")
        Self.savedCaptureJRadioButton_GenericModuleConfigurationJPanel.setBorder(BorderFactory_S.createEmptyBorder(0, 0, 0, 0))
        Self.savedCaptureJRadioButton_GenericModuleConfigurationJPanel.setMargin(New Insets.jinit_Insets(0, 0, 0, 0))
        Self.savedCaptureJRadioButton_GenericModuleConfigurationJPanel.addActionListener(New GenericModuleConfigurationJPanel_j6.jinit_GenericModuleConfigurationJPanel_j6(Self))
        Self.captureMotionAnalysisJCheckBox_GenericModuleConfigurationJPanel.setText("Motion Analysis")
        Self.captureMotionAnalysisJCheckBox_GenericModuleConfigurationJPanel.setToolTipText("Uses image comparison and contraints to locate moving objects")
        Self.captureMotionAnalysisJCheckBox_GenericModuleConfigurationJPanel.setBorder(BorderFactory_S.createEmptyBorder(0, 0, 0, 0))
        Self.captureMotionAnalysisJCheckBox_GenericModuleConfigurationJPanel.setMargin(New Insets.jinit_Insets(0, 0, 0, 0))
        Self.captureMotionAnalysisJCheckBox_GenericModuleConfigurationJPanel.addActionListener(New GenericModuleConfigurationJPanel_j7.jinit_GenericModuleConfigurationJPanel_j7(Self))
        Self.captureComparisonJCheckBox_GenericModuleConfigurationJPanel.setText("Comparison")
        Self.captureComparisonJCheckBox_GenericModuleConfigurationJPanel.setToolTipText("Compares the last two input images for multi image logic")
        Self.captureComparisonJCheckBox_GenericModuleConfigurationJPanel.setBorder(BorderFactory_S.createEmptyBorder(0, 0, 0, 0))
        Self.captureComparisonJCheckBox_GenericModuleConfigurationJPanel.setMargin(New Insets.jinit_Insets(0, 0, 0, 0))
        Self.captureComparisonJCheckBox_GenericModuleConfigurationJPanel.addActionListener(New GenericModuleConfigurationJPanel_j8.jinit_GenericModuleConfigurationJPanel_j8(Self))
        Self.jLabel3_GenericModuleConfigurationJPanel.setText("Image Processing:")
        Self.jLabel3_GenericModuleConfigurationJPanel.setToolTipText("Turns on/off various extended image processing")
        Local jPanel1Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel1_GenericModuleConfigurationJPanel)
        Self.jPanel1_GenericModuleConfigurationJPanel.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.screenCaptureJRadioButton_GenericModuleConfigurationJPanel).addComponent(Self.jLabel1_GenericModuleConfigurationJPanel).addComponent(Self.jLabel2_GenericModuleConfigurationJPanel).addComponent(Self.savedCaptureJRadioButton_GenericModuleConfigurationJPanel).addComponent(Self.captureMotionAnalysisJCheckBox_GenericModuleConfigurationJPanel).addComponent(Self.captureComparisonJCheckBox_GenericModuleConfigurationJPanel).addComponent(Self.jLabel3_GenericModuleConfigurationJPanel)).addContainerGap(22, JShort_S.jc().MAX_VALUE)))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addComponent(Self.jLabel1_GenericModuleConfigurationJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jLabel2_GenericModuleConfigurationJPanel).addGap(7, 7, 7).addComponent(Self.screenCaptureJRadioButton_GenericModuleConfigurationJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.savedCaptureJRadioButton_GenericModuleConfigurationJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jLabel3_GenericModuleConfigurationJPanel).addGap(7, 7, 7).addComponent(Self.captureComparisonJCheckBox_GenericModuleConfigurationJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.captureMotionAnalysisJCheckBox_GenericModuleConfigurationJPanel).addContainerGap(106, JShort_S.jc().MAX_VALUE)))
        Local genericProfilesJPanelLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.genericProfilesJPanel_GenericModuleConfigurationJPanel)
        Self.genericProfilesJPanel_GenericModuleConfigurationJPanel.setLayout(genericProfilesJPanelLayout)
        genericProfilesJPanelLayout.setHorizontalGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addComponent(Self.newProfileJButton_GenericModuleConfigurationJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.deleteProfileJButton_GenericModuleConfigurationJPanel)).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addComponent(Self.genericProfilesJScrollPane_GenericModuleConfigurationJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jPanel1_GenericModuleConfigurationJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 119, JShort_S.jc().MAX_VALUE))).addContainerGap()))
        genericProfilesJPanelLayout.setVerticalGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.newProfileJButton_GenericModuleConfigurationJPanel).addComponent(Self.deleteProfileJButton_GenericModuleConfigurationJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.jPanel1_GenericModuleConfigurationJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 246, JShort_S.jc().MAX_VALUE).addComponent(Self.genericProfilesJScrollPane_GenericModuleConfigurationJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 246, JShort_S.jc().MAX_VALUE))))
        Self.genericJTabbedPane_GenericModuleConfigurationJPanel.addTab("Profiles", Self.genericProfilesJPanel_GenericModuleConfigurationJPanel)
        Local blankGenericProfileActionsJPanelLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.blankGenericProfileActionsJPanel_GenericModuleConfigurationJPanel)
        Self.blankGenericProfileActionsJPanel_GenericModuleConfigurationJPanel.setLayout(blankGenericProfileActionsJPanelLayout)
        blankGenericProfileActionsJPanelLayout.setHorizontalGroup(blankGenericProfileActionsJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 395, JShort_S.jc().MAX_VALUE))
        blankGenericProfileActionsJPanelLayout.setVerticalGroup(blankGenericProfileActionsJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 275, JShort_S.jc().MAX_VALUE))
        Self.genericJTabbedPane_GenericModuleConfigurationJPanel.addTab("Actions", Self.blankGenericProfileActionsJPanel_GenericModuleConfigurationJPanel)
        Self.add(Self.genericJTabbedPane_GenericModuleConfigurationJPanel)
    End Method
    

    Method savedCaptureJRadioButtonActionPerformed(evt:ActionEvent)
        Try
            If Self.savedCaptureJRadioButton_GenericModuleConfigurationJPanel.isSelected() Then
                Self.logUtil_t.putF("Selected", Self, "savedCaptureJRadioButtonActionPerformed")
                Self.getSelectedGenericProfile().add(GenericProfileDataWorkerType_S.jc().SAVED_CAPTURE)
                Self.getSelectedGenericProfile().remove(GenericProfileDataWorkerType_S.jc().SCREEN_CAPTURE)
                Self.screenCaptureJRadioButton_GenericModuleConfigurationJPanel.setSelected(False)
                Self.getGenericProfiles().save()
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_GenericModuleConfigurationJPanel_t.EXCEPTION, Self, "savedCaptureJRadioButtonActionPerformed", e)
        End Try
    End Method
    

    Method screenCaptureJRadioButtonActionPerformed(evt:ActionEvent)
        Try
            If Self.screenCaptureJRadioButton_GenericModuleConfigurationJPanel.isSelected() Then
                Self.logUtil_t.putF("Selected", Self, "screenCaptureJRadioButtonActionPerformed")
                Self.getSelectedGenericProfile().add(GenericProfileDataWorkerType_S.jc().SCREEN_CAPTURE)
                Self.getSelectedGenericProfile().remove(GenericProfileDataWorkerType_S.jc().SAVED_CAPTURE)
                Self.savedCaptureJRadioButton_GenericModuleConfigurationJPanel.setSelected(False)
                Self.getGenericProfiles().save()
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_GenericModuleConfigurationJPanel_t.EXCEPTION, Self, "screenCaptureJRadioButtonActionPerformed", e)
        End Try
    End Method
    

    Method captureMotionAnalysisJCheckBoxActionPerformed(evt:ActionEvent)
        Try
            If Self.captureMotionAnalysisJCheckBox_GenericModuleConfigurationJPanel.isSelected() Then
                Self.getSelectedGenericProfile().add(GenericProfileDataWorkerType_S.jc().MOTION)
            Else
                Self.getSelectedGenericProfile().remove(GenericProfileDataWorkerType_S.jc().MOTION)
            End If
            Self.getGenericProfiles().save()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_GenericModuleConfigurationJPanel_t.EXCEPTION, Self, "captureComparisonJCheckBoxActionPerformed", e)
        End Try
    End Method
    

    Method captureComparisonJCheckBoxActionPerformed(evt:ActionEvent)
        Try
            If Self.captureComparisonJCheckBox_GenericModuleConfigurationJPanel.isSelected() Then
                Self.getSelectedGenericProfile().add(GenericProfileDataWorkerType_S.jc().COMPARISON)
            Else
                Self.getSelectedGenericProfile().remove(GenericProfileDataWorkerType_S.jc().COMPARISON)
            End If
            Self.getGenericProfiles().save()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_GenericModuleConfigurationJPanel_t.EXCEPTION, Self, "captureComparisonJCheckBoxActionPerformed", e)
        End Try
    End Method
    

    Method updateProfileUI(profileNameString:String)
        Self.getBlankGenericProfileActionsJPanel().removeAll()
        If profileNameString <> Null Then
            Local genericProfileActionsJPanel_l:GenericProfileActionsJPanel = New GenericProfileActionsJPanel.jinit_GenericProfileActionsJPanel()
            Self.setSelectedGenericProfile(Self.getGenericProfiles().get(profileNameString))
            Self.getSelectedGenericProfile().setGenericProfileActions(New GenericProfileActions.jinit_GenericProfileActions(genericProfileActionsJPanel_l, profileNameString))
            genericProfileActionsJPanel_l.setGenericProfileActions(Self.getSelectedGenericProfile().getGenericProfileActions())
            genericProfileActionsJPanel_l.selectFirstElement()
            Local layout:GroupLayout = GroupLayout(Self.getBlankGenericProfileActionsJPanel().getLayout())
            layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 395, JShort_S.jc().MAX_VALUE).addComponent(genericProfileActionsJPanel_l, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE))
            layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 256, JShort_S.jc().MAX_VALUE).addComponent(genericProfileActionsJPanel_l, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE))
            Self.updateProfileOptions()
            Self.logUtil_t.putF("Setting Configuration Profile JPanel", Self, "updateProfileUI")
        Else
            Self.logUtil_t.putF("Null Configuration Profile", Self, "updateProfileUI")
        End If
    End Method
    

    Method selectFirstElement()
        Self.genericProfilesJList_GenericModuleConfigurationJPanel.setModel(Self.getGenericProfiles().getDefaultListModelHelper().getListModel())
        If Self.genericProfilesJList_GenericModuleConfigurationJPanel.getModel().getSize() > 0 Then
            Self.genericProfilesJList_GenericModuleConfigurationJPanel.setSelectedValue(Self.genericProfilesJList_GenericModuleConfigurationJPanel.getModel().getElementAt(0), True)
            Self.updateProfileUI(String(Self.genericProfilesJList_GenericModuleConfigurationJPanel.getModel().getElementAt(0)))
        End If
    End Method
    

    Method updateProfileOptions()
        Self.logUtil_t.putF(Self.commonStrings_GenericModuleConfigurationJPanel_t.START, Self, "updateProfileOptions")
        Local genericProfile_l:GenericProfile = Self.getSelectedGenericProfile()
        Local vector:BasicArrayList = genericProfile_l.getGenericProfileDataWorkerTypeVector()
        Self.screenCaptureJRadioButton_GenericModuleConfigurationJPanel.setSelected(False)
        Self.savedCaptureJRadioButton_GenericModuleConfigurationJPanel.setSelected(False)
        Self.captureComparisonJCheckBox_GenericModuleConfigurationJPanel.setSelected(False)
        Self.captureMotionAnalysisJCheckBox_GenericModuleConfigurationJPanel.setSelected(False)
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local genericProfileDataWorkerType_l:GenericProfileDataWorkerType = GenericProfileDataWorkerType(vector.get(index))
            Self.logUtil_t.putF((genericProfile_l.getName() + " has GenericProfileDataWorkerType: ") + genericProfileDataWorkerType_l.toString(), Self, "updateProfileOptions")
            If genericProfileDataWorkerType_l = GenericProfileDataWorkerType_S.jc().SCREEN_CAPTURE Then
                Self.logUtil_t.putF("Screen Capture Selected", Self, "updateProfileOptions")
                Self.screenCaptureJRadioButton_GenericModuleConfigurationJPanel.setSelected(True)
            ElseIf genericProfileDataWorkerType_l = GenericProfileDataWorkerType_S.jc().SAVED_CAPTURE Then
                Self.logUtil_t.putF("Saved Capture Selected", Self, "updateProfileOptions")
                Self.savedCaptureJRadioButton_GenericModuleConfigurationJPanel.setSelected(True)
            ElseIf genericProfileDataWorkerType_l = GenericProfileDataWorkerType_S.jc().COMPARISON Then
                Self.logUtil_t.putF("Checking Comparison Box", Self, "updateProfileOptions")
                Self.captureComparisonJCheckBox_GenericModuleConfigurationJPanel.setSelected(True)
            ElseIf genericProfileDataWorkerType_l = GenericProfileDataWorkerType_S.jc().MOTION Then
                Self.logUtil_t.putF("Checking Motion Box", Self, "updateProfileOptions")
                Self.captureMotionAnalysisJCheckBox_GenericModuleConfigurationJPanel.setSelected(True)
            End If
                index :+ 1
            Wend
        End If
        If (Not Self.screenCaptureJRadioButton_GenericModuleConfigurationJPanel.isSelected()) And (Not Self.savedCaptureJRadioButton_GenericModuleConfigurationJPanel.isSelected()) Then
            Self.screenCaptureJRadioButton_GenericModuleConfigurationJPanel.setSelected(True)
            Self.getSelectedGenericProfile().add(GenericProfileDataWorkerType_S.jc().SCREEN_CAPTURE)
        End If
        Self.logUtil_t.putF(Self.commonStrings_GenericModuleConfigurationJPanel_t.END_, Self, "updateProfileOptions")
    End Method
    

    Method getBlankGenericProfileActionsJPanel:JPanel()
        Return Self.blankGenericProfileActionsJPanel_GenericModuleConfigurationJPanel
    End Method
    

    Method setBlankGenericProfileActionsJPanel(blankGenericProfileActionsJPanel:JPanel)
        Self.blankGenericProfileActionsJPanel_GenericModuleConfigurationJPanel = blankGenericProfileActionsJPanel
    End Method
    

    Method getGenericProfiles:GenericProfiles()
        Return Self.genericProfiles_GenericModuleConfigurationJPanel_t
    End Method
    

    Method setGenericProfiles(genericProfiles_l:GenericProfiles)
        Self.genericProfiles_GenericModuleConfigurationJPanel_t = genericProfiles_l
    End Method
    

    Method getSelectedGenericProfile:GenericProfile()
        Return Self.selectedGenericProfile_GenericModuleConfigurationJPanel
    End Method
    

    Method setSelectedGenericProfile(selectedGenericProfile:GenericProfile)
        Self.selectedGenericProfile_GenericModuleConfigurationJPanel = selectedGenericProfile
    End Method
    

    Method genericProfilesJListValueChanged(evt:ListSelectionEvent)
        Try
            Local profileNameString:String = String(Self.genericProfilesJList_GenericModuleConfigurationJPanel.getSelectedValue())
            Self.updateProfileUI(profileNameString)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_GenericModuleConfigurationJPanel_t.EXCEPTION, Self, "genericProfilesJListValueChanged", e)
        End Try
    End Method
    

    Method deleteProfileJButtonActionPerformed(evt:ActionEvent)
        Try
            Local anyType:Object[] = Self.genericProfilesJList_GenericModuleConfigurationJPanel.getSelectedValues()
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < anyType.Length
                Local nextSelectedValueString:String = String(anyType[index])
                Self.getGenericProfiles().remove(nextSelectedValueString)
                    index :+ 1
                Wend
            End If
            Self.selectFirstElement()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_GenericModuleConfigurationJPanel_t.EXCEPTION, Self, "deleteProfileJButtonActionPerformed", e)
        End Try
    End Method
    

    Method okNewProfileJButtonActionPerformed(evt:ActionEvent)
        Try
            Local newProfileName:String = Self.newProfileNameJTextField_GenericModuleConfigurationJPanel.getText()
            Self.getGenericProfiles().add(newProfileName)
            Self.genericProfilesJList_GenericModuleConfigurationJPanel.setModel(Self.getGenericProfiles().getDefaultListModelHelper().getListModel())
            Self.genericProfilesJList_GenericModuleConfigurationJPanel.setSelectedValue(newProfileName, True)
            Self.newProfileJDialog_GenericModuleConfigurationJPanel.setVisible(False)
            Self.updateProfileUI(newProfileName)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_GenericModuleConfigurationJPanel_t.EXCEPTION, Self, "okNewProfileJButtonActionPerformed", e)
        End Try
    End Method
    

    Method newProfileJButtonActionPerformed(evt:ActionEvent)
        Self.newProfileJDialog_GenericModuleConfigurationJPanel.setVisible(True)
    End Method
End Type

Type GenericModuleConfigurationJPanel_S
    Global jinst:GenericModuleConfigurationJPanel_S

    Function jc:GenericModuleConfigurationJPanel_S()
        If jinst = Null Then
            jinst = New GenericModuleConfigurationJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type GenericModuleConfigurationJPanel_j1 Extends ActionListener
    Field jouter:GenericModuleConfigurationJPanel

    Method jinit_GenericModuleConfigurationJPanel_j1:GenericModuleConfigurationJPanel_j1(jouter:GenericModuleConfigurationJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.okNewProfileJButtonActionPerformed(evt)
            End Method
End Type

Type GenericModuleConfigurationJPanel_j2 Extends ListSelectionListener
    Field jouter:GenericModuleConfigurationJPanel

    Method jinit_GenericModuleConfigurationJPanel_j2:GenericModuleConfigurationJPanel_j2(jouter:GenericModuleConfigurationJPanel)
        Self.jouter = jouter
        Self.jinit_ListSelectionListener()
        Return Self
    End Method


            Method valueChanged(evt:ListSelectionEvent)
                Self.jouter.genericProfilesJListValueChanged(evt)
            End Method
End Type

Type GenericModuleConfigurationJPanel_j3 Extends ActionListener
    Field jouter:GenericModuleConfigurationJPanel

    Method jinit_GenericModuleConfigurationJPanel_j3:GenericModuleConfigurationJPanel_j3(jouter:GenericModuleConfigurationJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.newProfileJButtonActionPerformed(evt)
            End Method
End Type

Type GenericModuleConfigurationJPanel_j4 Extends ActionListener
    Field jouter:GenericModuleConfigurationJPanel

    Method jinit_GenericModuleConfigurationJPanel_j4:GenericModuleConfigurationJPanel_j4(jouter:GenericModuleConfigurationJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.deleteProfileJButtonActionPerformed(evt)
            End Method
End Type

Type GenericModuleConfigurationJPanel_j5 Extends ActionListener
    Field jouter:GenericModuleConfigurationJPanel

    Method jinit_GenericModuleConfigurationJPanel_j5:GenericModuleConfigurationJPanel_j5(jouter:GenericModuleConfigurationJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.screenCaptureJRadioButtonActionPerformed(evt)
            End Method
End Type

Type GenericModuleConfigurationJPanel_j6 Extends ActionListener
    Field jouter:GenericModuleConfigurationJPanel

    Method jinit_GenericModuleConfigurationJPanel_j6:GenericModuleConfigurationJPanel_j6(jouter:GenericModuleConfigurationJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.savedCaptureJRadioButtonActionPerformed(evt)
            End Method
End Type

Type GenericModuleConfigurationJPanel_j7 Extends ActionListener
    Field jouter:GenericModuleConfigurationJPanel

    Method jinit_GenericModuleConfigurationJPanel_j7:GenericModuleConfigurationJPanel_j7(jouter:GenericModuleConfigurationJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.captureMotionAnalysisJCheckBoxActionPerformed(evt)
            End Method
End Type

Type GenericModuleConfigurationJPanel_j8 Extends ActionListener
    Field jouter:GenericModuleConfigurationJPanel

    Method jinit_GenericModuleConfigurationJPanel_j8:GenericModuleConfigurationJPanel_j8(jouter:GenericModuleConfigurationJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.captureComparisonJCheckBoxActionPerformed(evt)
            End Method
End Type

