' Generated Code Do Not Modify
' package org.allbinary.image.gui
' juses JPanel ImageAnalysisResults JLabel JTextField JComboBox DefaultComboBoxModel CommonPhoneStrings GroupLayout LayoutStyle JShort ImageColorRangeResults JLong JFloat ImageColorResults

Type ImageAnalysisResultsJPanel Extends JPanel
    Field avgBlueJTextField_ImageAnalysisResultsJPanel:JTextField
    Field avgGreenJTextField_ImageAnalysisResultsJPanel:JTextField
    Field avgRedJTextField_ImageAnalysisResultsJPanel:JTextField
    Field jComboBox1_ImageAnalysisResultsJPanel:JComboBox
    Field jLabel1_ImageAnalysisResultsJPanel:JLabel
    Field jLabel10_ImageAnalysisResultsJPanel:JLabel
    Field jLabel11_ImageAnalysisResultsJPanel:JLabel
    Field jLabel12_ImageAnalysisResultsJPanel:JLabel
    Field jLabel13_ImageAnalysisResultsJPanel:JLabel
    Field jLabel2_ImageAnalysisResultsJPanel:JLabel
    Field jLabel3_ImageAnalysisResultsJPanel:JLabel
    Field jLabel4_ImageAnalysisResultsJPanel:JLabel
    Field jLabel5_ImageAnalysisResultsJPanel:JLabel
    Field jLabel6_ImageAnalysisResultsJPanel:JLabel
    Field jLabel7_ImageAnalysisResultsJPanel:JLabel
    Field jLabel8_ImageAnalysisResultsJPanel:JLabel
    Field jLabel9_ImageAnalysisResultsJPanel:JLabel
    Field matchingPixelsJTextField_ImageAnalysisResultsJPanel:JTextField
    Field maxBlueJTextField_ImageAnalysisResultsJPanel:JTextField
    Field maxGreenJTextField_ImageAnalysisResultsJPanel:JTextField
    Field maxRedJTextField_ImageAnalysisResultsJPanel:JTextField
    Field minBlueJTextField_ImageAnalysisResultsJPanel:JTextField
    Field minGreenJTextField_ImageAnalysisResultsJPanel:JTextField
    Field minRedJTextField_ImageAnalysisResultsJPanel:JTextField
    Field percentMatchingJTextField_ImageAnalysisResultsJPanel:JTextField
    Field totalPixelsJTextField_ImageAnalysisResultsJPanel:JTextField
    

    Method jinit_ImageAnalysisResultsJPanel:ImageAnalysisResultsJPanel(imageAnalysisResultsArray:ImageAnalysisResults[])
        Self.jinit_JPanel()
        Self.initComponents()
        Local imageAnalysisResults_l:ImageAnalysisResults = imageAnalysisResultsArray[0]
        Self.updateImageColorRangeResults(imageAnalysisResults_l)
        Return Self
    End Method
    

    Method initComponents()
        Self.jLabel1_ImageAnalysisResultsJPanel = New JLabel.jinit_JLabel()
        Self.jLabel2_ImageAnalysisResultsJPanel = New JLabel.jinit_JLabel()
        Self.jLabel3_ImageAnalysisResultsJPanel = New JLabel.jinit_JLabel()
        Self.percentMatchingJTextField_ImageAnalysisResultsJPanel = New JTextField.jinit_JTextField()
        Self.totalPixelsJTextField_ImageAnalysisResultsJPanel = New JTextField.jinit_JTextField()
        Self.matchingPixelsJTextField_ImageAnalysisResultsJPanel = New JTextField.jinit_JTextField()
        Self.jComboBox1_ImageAnalysisResultsJPanel = New JComboBox.jinit_JComboBox()
        Self.jLabel4_ImageAnalysisResultsJPanel = New JLabel.jinit_JLabel()
        Self.jLabel5_ImageAnalysisResultsJPanel = New JLabel.jinit_JLabel()
        Self.jLabel6_ImageAnalysisResultsJPanel = New JLabel.jinit_JLabel()
        Self.jLabel7_ImageAnalysisResultsJPanel = New JLabel.jinit_JLabel()
        Self.avgRedJTextField_ImageAnalysisResultsJPanel = New JTextField.jinit_JTextField()
        Self.avgGreenJTextField_ImageAnalysisResultsJPanel = New JTextField.jinit_JTextField()
        Self.avgBlueJTextField_ImageAnalysisResultsJPanel = New JTextField.jinit_JTextField()
        Self.minGreenJTextField_ImageAnalysisResultsJPanel = New JTextField.jinit_JTextField()
        Self.jLabel8_ImageAnalysisResultsJPanel = New JLabel.jinit_JLabel()
        Self.jLabel9_ImageAnalysisResultsJPanel = New JLabel.jinit_JLabel()
        Self.jLabel10_ImageAnalysisResultsJPanel = New JLabel.jinit_JLabel()
        Self.minRedJTextField_ImageAnalysisResultsJPanel = New JTextField.jinit_JTextField()
        Self.minBlueJTextField_ImageAnalysisResultsJPanel = New JTextField.jinit_JTextField()
        Self.jLabel11_ImageAnalysisResultsJPanel = New JLabel.jinit_JLabel()
        Self.jLabel12_ImageAnalysisResultsJPanel = New JLabel.jinit_JLabel()
        Self.jLabel13_ImageAnalysisResultsJPanel = New JLabel.jinit_JLabel()
        Self.maxRedJTextField_ImageAnalysisResultsJPanel = New JTextField.jinit_JTextField()
        Self.maxGreenJTextField_ImageAnalysisResultsJPanel = New JTextField.jinit_JTextField()
        Self.maxBlueJTextField_ImageAnalysisResultsJPanel = New JTextField.jinit_JTextField()
        Self.jLabel1_ImageAnalysisResultsJPanel.setText("Matching Pixels:")
        Self.jLabel2_ImageAnalysisResultsJPanel.setText("Total Pixels:")
        Self.jLabel3_ImageAnalysisResultsJPanel.setText("Percent Matching:")
        Self.percentMatchingJTextField_ImageAnalysisResultsJPanel.setEditable(False)
        Self.totalPixelsJTextField_ImageAnalysisResultsJPanel.setEditable(False)
        Self.matchingPixelsJTextField_ImageAnalysisResultsJPanel.setEditable(False)
        Self.jComboBox1_ImageAnalysisResultsJPanel.setModel(New DefaultComboBoxModel.jinit_DefaultComboBoxModel([String(CommonPhoneStrings_S.getInstance().ONE)]))
        Self.jComboBox1_ImageAnalysisResultsJPanel.setEnabled(False)
        Self.jLabel4_ImageAnalysisResultsJPanel.setText("Image:")
        Self.jLabel5_ImageAnalysisResultsJPanel.setText("Average Red:")
        Self.jLabel6_ImageAnalysisResultsJPanel.setText("Average Green:")
        Self.jLabel7_ImageAnalysisResultsJPanel.setText("Average Blue:")
        Self.avgRedJTextField_ImageAnalysisResultsJPanel.setEditable(False)
        Self.avgGreenJTextField_ImageAnalysisResultsJPanel.setEditable(False)
        Self.avgBlueJTextField_ImageAnalysisResultsJPanel.setEditable(False)
        Self.minGreenJTextField_ImageAnalysisResultsJPanel.setEditable(False)
        Self.jLabel8_ImageAnalysisResultsJPanel.setText("Min Red:")
        Self.jLabel9_ImageAnalysisResultsJPanel.setText("Min Green:")
        Self.jLabel10_ImageAnalysisResultsJPanel.setText("Min Blue:")
        Self.minRedJTextField_ImageAnalysisResultsJPanel.setEditable(False)
        Self.minBlueJTextField_ImageAnalysisResultsJPanel.setEditable(False)
        Self.jLabel11_ImageAnalysisResultsJPanel.setText("Max Red:")
        Self.jLabel12_ImageAnalysisResultsJPanel.setText("Max Green:")
        Self.jLabel13_ImageAnalysisResultsJPanel.setText("Max Blue:")
        Self.maxRedJTextField_ImageAnalysisResultsJPanel.setEditable(False)
        Self.maxGreenJTextField_ImageAnalysisResultsJPanel.setEditable(False)
        Self.maxBlueJTextField_ImageAnalysisResultsJPanel.setEditable(False)
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.jLabel3_ImageAnalysisResultsJPanel).addComponent(Self.jLabel2_ImageAnalysisResultsJPanel).addComponent(Self.jLabel1_ImageAnalysisResultsJPanel).addComponent(Self.jLabel5_ImageAnalysisResultsJPanel).addComponent(Self.jLabel6_ImageAnalysisResultsJPanel).addComponent(Self.jLabel7_ImageAnalysisResultsJPanel).addComponent(Self.jLabel4_ImageAnalysisResultsJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.jComboBox1_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 81, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.avgBlueJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 81, JShort_S.jc().MAX_VALUE).addComponent(Self.avgGreenJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 81, JShort_S.jc().MAX_VALUE).addComponent(Self.avgRedJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 81, JShort_S.jc().MAX_VALUE).addComponent(Self.totalPixelsJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 81, JShort_S.jc().MAX_VALUE).addComponent(Self.percentMatchingJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 81, JShort_S.jc().MAX_VALUE).addComponent(Self.matchingPixelsJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 81, JShort_S.jc().MAX_VALUE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.jLabel12_ImageAnalysisResultsJPanel).addComponent(Self.jLabel13_ImageAnalysisResultsJPanel).addComponent(Self.jLabel8_ImageAnalysisResultsJPanel).addComponent(Self.jLabel9_ImageAnalysisResultsJPanel).addComponent(Self.jLabel10_ImageAnalysisResultsJPanel).addComponent(Self.jLabel11_ImageAnalysisResultsJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.minRedJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 82, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.maxGreenJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 82, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.minGreenJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 82, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.minBlueJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 82, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.maxRedJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 82, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.maxBlueJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 82, GroupLayout_S.jc().PREFERRED_SIZE)).addContainerGap(18, JShort_S.jc().MAX_VALUE)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel4_ImageAnalysisResultsJPanel).addComponent(Self.jComboBox1_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel1_ImageAnalysisResultsJPanel).addComponent(Self.matchingPixelsJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.jLabel8_ImageAnalysisResultsJPanel).addComponent(Self.minRedJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel2_ImageAnalysisResultsJPanel).addComponent(Self.totalPixelsJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.jLabel9_ImageAnalysisResultsJPanel).addComponent(Self.minGreenJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel3_ImageAnalysisResultsJPanel).addComponent(Self.percentMatchingJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.jLabel10_ImageAnalysisResultsJPanel).addComponent(Self.minBlueJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel5_ImageAnalysisResultsJPanel).addComponent(Self.avgRedJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.jLabel11_ImageAnalysisResultsJPanel).addComponent(Self.maxRedJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel6_ImageAnalysisResultsJPanel).addComponent(Self.avgGreenJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.maxGreenJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.jLabel12_ImageAnalysisResultsJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel7_ImageAnalysisResultsJPanel).addComponent(Self.avgBlueJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.jLabel13_ImageAnalysisResultsJPanel).addComponent(Self.maxBlueJTextField_ImageAnalysisResultsJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE))))
    End Method
    

    Method updateImageColorRangeResults(imageAnalysisResults_l:ImageAnalysisResults)
        Local imageColorRangeResults_l:ImageColorRangeResults = imageAnalysisResults_l.getImageColorRangeResults()
        Self.matchingPixelsJTextField_ImageAnalysisResultsJPanel.setText(New JLong.jinit_JLong(imageColorRangeResults_l.getMatchingPixelsChecked()).toString())
        Self.totalPixelsJTextField_ImageAnalysisResultsJPanel.setText(New JLong.jinit_JLong(imageColorRangeResults_l.getTotalPixelsChecked()).toString())
        Self.percentMatchingJTextField_ImageAnalysisResultsJPanel.setText(New JFloat.jinit_JFloat(imageColorRangeResults_l.getPercent()).toString())
        Local imageColorResults_l:ImageColorResults = imageAnalysisResults_l.getImageColorResults()
        Self.avgRedJTextField_ImageAnalysisResultsJPanel.setText(New JFloat.jinit_JFloat(imageColorResults_l.getColorAverage().getAvgRed()).toString())
        Self.avgGreenJTextField_ImageAnalysisResultsJPanel.setText(New JFloat.jinit_JFloat(imageColorResults_l.getColorAverage().getAvgGreen()).toString())
        Self.avgBlueJTextField_ImageAnalysisResultsJPanel.setText(New JFloat.jinit_JFloat(imageColorResults_l.getColorAverage().getAvgBlue()).toString())
        Self.minRedJTextField_ImageAnalysisResultsJPanel.setText(New JLong.jinit_JLong(imageColorResults_l.getColorRange().getMinRed()).toString())
        Self.minGreenJTextField_ImageAnalysisResultsJPanel.setText(New JLong.jinit_JLong(imageColorResults_l.getColorRange().getMinGreen()).toString())
        Self.minBlueJTextField_ImageAnalysisResultsJPanel.setText(New JLong.jinit_JLong(imageColorResults_l.getColorRange().getMinBlue()).toString())
        Self.maxRedJTextField_ImageAnalysisResultsJPanel.setText(New JLong.jinit_JLong(imageColorResults_l.getColorRange().getMaxRed()).toString())
        Self.maxGreenJTextField_ImageAnalysisResultsJPanel.setText(New JLong.jinit_JLong(imageColorResults_l.getColorRange().getMaxGreen()).toString())
        Self.maxBlueJTextField_ImageAnalysisResultsJPanel.setText(New JLong.jinit_JLong(imageColorResults_l.getColorRange().getMaxBlue()).toString())
    End Method
End Type

Type ImageAnalysisResultsJPanel_S
    Global jinst:ImageAnalysisResultsJPanel_S

    Function jc:ImageAnalysisResultsJPanel_S()
        If jinst = Null Then
            jinst = New ImageAnalysisResultsJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

