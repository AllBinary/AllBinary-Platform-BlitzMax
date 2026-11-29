' Generated Code Do Not Modify
' package org.allbinary.image.gui
' juses JPanel ImageProcessorInputCompositeInterface LogUtil CommonStrings ImageStrings ImagesRatioUtil ImageProcessorInput ImageIconUnique ImageUnifierProperties BufferedImage Exception DefaultListModel ImageUtil JDouble ImageUnifierUtil ImageIcon Icon JLabel JInteger ImageUnifierCell CommonPhoneStrings JScrollPane JList JButton JTextField Dimension ActionListener ActionEvent PropertyChangeListener PropertyChangeEvent KeyAdapter KeyEvent GroupLayout JShort LayoutStyle File StringMaker CommonSeps StringUtil ImagePersistanceUtil FileWrapperUtil

Type ImageUnifierJPanel Extends JPanel Implements ImageProcessorInputCompositeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_ImageUnifierJPanel_t:CommonStrings
    Field imageStrings_ImageUnifierJPanel_t:ImageStrings
    Field imagesRatioUtil_ImageUnifierJPanel_t:ImagesRatioUtil
    Field imageProcessorInput_ImageUnifierJPanel_t:ImageProcessorInput
    Field icon_ImageUnifierJPanel:ImageIconUnique[]
    Field imageUnifierProperties_ImageUnifierJPanel_t:ImageUnifierProperties
    Field result_ImageUnifierJPanel:BufferedImage
    Field isImageFillIn_ImageUnifierJPanel:Int
    Field avgRatioJTextField_ImageUnifierJPanel:JTextField
    Field cellHeightJTextField_ImageUnifierJPanel:JTextField
    Field cellRatioJTextField_ImageUnifierJPanel:JTextField
    Field cellWidthJTextField_ImageUnifierJPanel:JTextField
    Field columnsJTextField_ImageUnifierJPanel:JTextField
    Field downJButton_ImageUnifierJPanel:JButton
    Field fudgeItJButton_ImageUnifierJPanel:JButton
    Field imageJList_ImageUnifierJPanel:JList
    Field jButton1_ImageUnifierJPanel:JButton
    Field jButton2_ImageUnifierJPanel:JButton
    Field jButtonOrder_ImageUnifierJPanel:JButton
    Field jLabel1_ImageUnifierJPanel:JLabel
    Field jLabel2_ImageUnifierJPanel:JLabel
    Field jLabel3_ImageUnifierJPanel:JLabel
    Field jLabel4_ImageUnifierJPanel:JLabel
    Field jLabel5_ImageUnifierJPanel:JLabel
    Field jLabel6_ImageUnifierJPanel:JLabel
    Field jPanel1_ImageUnifierJPanel:JPanel
    Field jScrollPane1_ImageUnifierJPanel:JScrollPane
    Field jScrollPane2_ImageUnifierJPanel:JScrollPane
    Field rowsJTextField_ImageUnifierJPanel:JTextField
    Field upJButton_ImageUnifierJPanel:JButton

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageUnifierJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ImageUnifierJPanel_t = CommonStrings_S.getInstance()
        Self.imageStrings_ImageUnifierJPanel_t = ImageStrings_S.getInstance()
        Self.imagesRatioUtil_ImageUnifierJPanel_t = ImagesRatioUtil_S.getInstance()
        Self.isImageFillIn_ImageUnifierJPanel = True
    End Method
    

    Method jinit_ImageUnifierJPanel:ImageUnifierJPanel(imageProcessorInput_l:ImageProcessorInput)
        Self.jinit_JPanel()
        Self.jfields_ImageUnifierJPanel()
        Self.initComponents()
        Self.setImageProcessorInput(imageProcessorInput_l)
        Return Self
    End Method
    

    Method init()
        Try
            Local imageProcessorInput_l:ImageProcessorInput = Self.getImageProcessorInput()
            Local bufferedImageArray:BufferedImage[] = imageProcessorInput_l.getBufferedImageArray()
            Self.icon_ImageUnifierJPanel = New ImageIconUnique[bufferedImageArray.Length]
            Local defaultListModel_l:DefaultListModel = New DefaultListModel.jinit_DefaultListModel()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < bufferedImageArray.Length
                Local width:Double = bufferedImageArray[index].getWidth()
                Local height:Double = bufferedImageArray[index].getHeight()
                Local newWidth:Int = 52
                Local oldRatio:Double = width / height
                Local newHeight:Int = JR.d2i((Double(newWidth) / oldRatio))
                Local iconBufferedImage:BufferedImage = ImageUtil_S.getInstance().createBufferedImage(bufferedImageArray[index], newWidth, newHeight, True)
                Self.icon_ImageUnifierJPanel[index] = New ImageIconUnique.jinit_ImageIconUnique(iconBufferedImage, index)
                defaultListModel_l.addElement(Self.icon_ImageUnifierJPanel[index])
                    index :+ 1
                Wend
            End If
            Self.imageJList_ImageUnifierJPanel.setModel(defaultListModel_l)
            Self.updateOnPropertiesChange()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageUnifierJPanel_t.EXCEPTION, Self, Self.commonStrings_ImageUnifierJPanel_t.INIT, e)
        End Try
    End Method
    

    Method updateImage()
        Try
            Local bufferedImageArray:BufferedImage[] = Self.getImageProcessorInput().getBufferedImageArray()
            Local tempBufferedImageArray:BufferedImage[] = New BufferedImage[bufferedImageArray.Length]
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < bufferedImageArray.Length
                Local indexedImageIcon:ImageIconUnique = ImageIconUnique(Self.imageJList_ImageUnifierJPanel.getModel().getElementAt(index))
                Local bufferedImage_l:BufferedImage = ImageUtil_S.getInstance().createBufferedImage(bufferedImageArray[indexedImageIcon.getId()], Self.imageUnifierProperties_ImageUnifierJPanel_t.getImageUnifierCell().getWidth(), Self.imageUnifierProperties_ImageUnifierJPanel_t.getImageUnifierCell().getHeight(), False)
                tempBufferedImageArray[index] = bufferedImage_l
                    index :+ 1
                Wend
            End If
            Local totalImages:Int = Self.imageUnifierProperties_ImageUnifierJPanel_t.getRows() * Self.imageUnifierProperties_ImageUnifierJPanel_t.getColumns()
            Local averageRatio:Double = Self.imagesRatioUtil_ImageUnifierJPanel_t.getAverage(tempBufferedImageArray, totalImages)
            Local averageRatioString:String = New JDouble.jinit_JDouble(averageRatio).toString()
            If (averageRatioString).Length > 4 Then
                averageRatioString = (averageRatioString)[0..4]
            End If
            Self.avgRatioJTextField_ImageUnifierJPanel.setText(averageRatioString)
            Self.fudgeItJButton_ImageUnifierJPanel.setEnabled(False)
            If (Not Self.imagesRatioUtil_ImageUnifierJPanel_t.isEqual(tempBufferedImageArray, totalImages)) Then
                If Self.isImageFillIn_ImageUnifierJPanel Then
                    Self.fudgeItJButton_ImageUnifierJPanel.setEnabled(True)
                End If
            End If
            Self.updateImage(tempBufferedImageArray)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageUnifierJPanel_t.EXCEPTION, Self, "updateImage", e)
        End Try
    End Method
    

    Method updateImageWithFudgedImages()
        Try
            Local bufferedImageArray:BufferedImage[] = Self.getImageProcessorInput().getBufferedImageArray()
            Local tempBufferedImageArray:BufferedImage[] = New BufferedImage[bufferedImageArray.Length]
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < bufferedImageArray.Length
                Local indexedImageIcon:ImageIconUnique = ImageIconUnique(Self.imageJList_ImageUnifierJPanel.getModel().getElementAt(index))
                Local bufferedImage_l:BufferedImage = ImageUtil_S.getInstance().createBufferedImage(bufferedImageArray[indexedImageIcon.getId()], Self.imageUnifierProperties_ImageUnifierJPanel_t.getImageUnifierCell().getWidth(), Self.imageUnifierProperties_ImageUnifierJPanel_t.getImageUnifierCell().getHeight(), False)
                tempBufferedImageArray[index] = bufferedImage_l
                    index :+ 1
                Wend
            End If
            Local totalImages:Int = Self.imageUnifierProperties_ImageUnifierJPanel_t.getRows() * Self.imageUnifierProperties_ImageUnifierJPanel_t.getColumns()
            Local averageRatio:Double = Self.imagesRatioUtil_ImageUnifierJPanel_t.getAverage(tempBufferedImageArray, totalImages)
            Local fudgedBufferedImageArray:BufferedImage[] = Self.imagesRatioUtil_ImageUnifierJPanel_t.fudge(tempBufferedImageArray, totalImages, averageRatio)
            Self.updateImage(fudgedBufferedImageArray)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageUnifierJPanel_t.EXCEPTION, Self, "updateImageWithFudgedImages", e)
        End Try
    End Method
    

    Method updateImage(tempBufferedImageArray:BufferedImage[])
        Self.result_ImageUnifierJPanel = ImageUnifierUtil_S.getInstance().getImage(tempBufferedImageArray, Self.imageUnifierProperties_ImageUnifierJPanel_t)
        Local image:Icon = New ImageIcon.jinit_ImageIcon(Self.result_ImageUnifierJPanel)
        Local label:JLabel = New JLabel.jinit_JLabel(image)
        Self.jScrollPane2_ImageUnifierJPanel.getViewport().add(label)
        Self.updateUI()
    End Method
    

    Method updateOnPropertiesChange()
        If (((Self.rowsJTextField_ImageUnifierJPanel.getText().length() > 0) And (Self.columnsJTextField_ImageUnifierJPanel.getText().length() > 0)) And (Self.cellWidthJTextField_ImageUnifierJPanel.getText().length() > 0)) And (Self.cellHeightJTextField_ImageUnifierJPanel.getText().length() > 0) Then
            Self.imageUnifierProperties_ImageUnifierJPanel_t = New ImageUnifierProperties.jinit_ImageUnifierProperties()
            Self.imageUnifierProperties_ImageUnifierJPanel_t.setRows(New JInteger.jinit_JInteger(Self.rowsJTextField_ImageUnifierJPanel.getText()))
            Self.imageUnifierProperties_ImageUnifierJPanel_t.setColumns(New JInteger.jinit_JInteger(Self.columnsJTextField_ImageUnifierJPanel.getText()))
            Local imageUnifierCell_l:ImageUnifierCell = New ImageUnifierCell.jinit_ImageUnifierCell(New JInteger.jinit_JInteger(Self.cellWidthJTextField_ImageUnifierJPanel.getText()), New JInteger.jinit_JInteger(Self.cellHeightJTextField_ImageUnifierJPanel.getText()))
            Self.imageUnifierProperties_ImageUnifierJPanel_t.setImageUnifierCell(imageUnifierCell_l)
            Local cellRatio:Double = (Double(imageUnifierCell_l.getWidth()) / imageUnifierCell_l.getHeight())
            Local cellRatioString:String = New JDouble.jinit_JDouble(cellRatio).toString()
            If (cellRatioString).Length > 4 Then
                cellRatioString = (cellRatioString)[0..4]
            End If
            Self.cellRatioJTextField_ImageUnifierJPanel.setText(cellRatioString)
            Self.updateImage()
        End If
    End Method
    

    Method initComponents()
        Local commonPhoneStrings_l:CommonPhoneStrings = CommonPhoneStrings_S.getInstance()
        Self.jScrollPane1_ImageUnifierJPanel = New JScrollPane.jinit_JScrollPane()
        Self.imageJList_ImageUnifierJPanel = New JList.jinit_JList()
        Self.jScrollPane2_ImageUnifierJPanel = New JScrollPane.jinit_JScrollPane()
        Self.jPanel1_ImageUnifierJPanel = New JPanel.jinit_JPanel()
        Self.jButton1_ImageUnifierJPanel = New JButton.jinit_JButton()
        Self.upJButton_ImageUnifierJPanel = New JButton.jinit_JButton()
        Self.downJButton_ImageUnifierJPanel = New JButton.jinit_JButton()
        Self.fudgeItJButton_ImageUnifierJPanel = New JButton.jinit_JButton()
        Self.jLabel2_ImageUnifierJPanel = New JLabel.jinit_JLabel()
        Self.columnsJTextField_ImageUnifierJPanel = New JTextField.jinit_JTextField()
        Self.jLabel1_ImageUnifierJPanel = New JLabel.jinit_JLabel()
        Self.rowsJTextField_ImageUnifierJPanel = New JTextField.jinit_JTextField()
        Self.jLabel3_ImageUnifierJPanel = New JLabel.jinit_JLabel()
        Self.cellWidthJTextField_ImageUnifierJPanel = New JTextField.jinit_JTextField()
        Self.jLabel4_ImageUnifierJPanel = New JLabel.jinit_JLabel()
        Self.cellHeightJTextField_ImageUnifierJPanel = New JTextField.jinit_JTextField()
        Self.jLabel5_ImageUnifierJPanel = New JLabel.jinit_JLabel()
        Self.cellRatioJTextField_ImageUnifierJPanel = New JTextField.jinit_JTextField()
        Self.jLabel6_ImageUnifierJPanel = New JLabel.jinit_JLabel()
        Self.avgRatioJTextField_ImageUnifierJPanel = New JTextField.jinit_JTextField()
        Self.jButton2_ImageUnifierJPanel = New JButton.jinit_JButton()
        Self.jButtonOrder_ImageUnifierJPanel = New JButton.jinit_JButton()
        Self.setMinimumSize(New Dimension.jinit_Dimension(500, 375))
        Self.setPreferredSize(New Dimension.jinit_Dimension(0, 0))
        Self.imageJList_ImageUnifierJPanel.setMinimumSize(New Dimension.jinit_Dimension(50, 0))
        Self.jScrollPane1_ImageUnifierJPanel.setViewportView(Self.imageJList_ImageUnifierJPanel)
        Self.jButton1_ImageUnifierJPanel.setText("Save")
        Self.jButton1_ImageUnifierJPanel.addActionListener(New ImageUnifierJPanel_j1.jinit_ImageUnifierJPanel_j1(Self))
        Self.upJButton_ImageUnifierJPanel.setText("Up")
        Self.upJButton_ImageUnifierJPanel.addActionListener(New ImageUnifierJPanel_j2.jinit_ImageUnifierJPanel_j2(Self))
        Self.downJButton_ImageUnifierJPanel.setText("Down")
        Self.downJButton_ImageUnifierJPanel.addActionListener(New ImageUnifierJPanel_j3.jinit_ImageUnifierJPanel_j3(Self))
        Self.fudgeItJButton_ImageUnifierJPanel.setText("Fudge It!")
        Self.fudgeItJButton_ImageUnifierJPanel.addActionListener(New ImageUnifierJPanel_j4.jinit_ImageUnifierJPanel_j4(Self))
        Self.jLabel2_ImageUnifierJPanel.setText("Columns:")
        Self.columnsJTextField_ImageUnifierJPanel.setText(commonPhoneStrings_l.TWO)
        Self.columnsJTextField_ImageUnifierJPanel.addActionListener(New ImageUnifierJPanel_j5.jinit_ImageUnifierJPanel_j5(Self))
        Self.columnsJTextField_ImageUnifierJPanel.addPropertyChangeListener(New ImageUnifierJPanel_j6.jinit_ImageUnifierJPanel_j6(Self))
        Self.columnsJTextField_ImageUnifierJPanel.addKeyListener(New ImageUnifierJPanel_j7.jinit_ImageUnifierJPanel_j7(Self))
        Self.jLabel1_ImageUnifierJPanel.setText("Rows:")
        Self.rowsJTextField_ImageUnifierJPanel.setText(commonPhoneStrings_l.TWO)
        Self.rowsJTextField_ImageUnifierJPanel.addActionListener(New ImageUnifierJPanel_j8.jinit_ImageUnifierJPanel_j8(Self))
        Self.jLabel3_ImageUnifierJPanel.setText("Cell Width:")
        Self.cellWidthJTextField_ImageUnifierJPanel.setText("200")
        Self.cellWidthJTextField_ImageUnifierJPanel.addActionListener(New ImageUnifierJPanel_j9.jinit_ImageUnifierJPanel_j9(Self))
        Self.jLabel4_ImageUnifierJPanel.setText("Cell Height:")
        Self.cellHeightJTextField_ImageUnifierJPanel.setText("150")
        Self.cellHeightJTextField_ImageUnifierJPanel.addActionListener(New ImageUnifierJPanel_j10.jinit_ImageUnifierJPanel_j10(Self))
        Self.jLabel5_ImageUnifierJPanel.setText("Cell Ratio:")
        Self.cellRatioJTextField_ImageUnifierJPanel.setEditable(False)
        Self.jLabel6_ImageUnifierJPanel.setText("Avg Image Ratio:")
        Self.avgRatioJTextField_ImageUnifierJPanel.setEditable(False)
        Self.jButton2_ImageUnifierJPanel.setText(Self.commonStrings_ImageUnifierJPanel_t.UPDATE)
        Self.jButton2_ImageUnifierJPanel.addActionListener(New ImageUnifierJPanel_j11.jinit_ImageUnifierJPanel_j11(Self))
        Self.jButtonOrder_ImageUnifierJPanel.setText("Order")
        Self.jButtonOrder_ImageUnifierJPanel.addActionListener(New ImageUnifierJPanel_j12.jinit_ImageUnifierJPanel_j12(Self))
        Local jPanel1Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel1_ImageUnifierJPanel)
        Self.jPanel1_ImageUnifierJPanel.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(GroupLayout_S.jc().Alignment.TRAILING, jPanel1Layout.createSequentialGroup().addContainerGap().addGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.TRAILING).addComponent(Self.jButton1_ImageUnifierJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 151, JShort_S.jc().MAX_VALUE).addGroup(jPanel1Layout.createSequentialGroup().addComponent(Self.upJButton_ImageUnifierJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 71, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, 10, JShort_S.jc().MAX_VALUE).addComponent(Self.downJButton_ImageUnifierJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 70, GroupLayout_S.jc().PREFERRED_SIZE)).addComponent(Self.fudgeItJButton_ImageUnifierJPanel, GroupLayout_S.jc().Alignment.LEADING, GroupLayout_S.jc().DEFAULT_SIZE, 151, JShort_S.jc().MAX_VALUE).addGroup(GroupLayout_S.jc().Alignment.LEADING, jPanel1Layout.createSequentialGroup().addComponent(Self.jLabel3_ImageUnifierJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, 99, GroupLayout_S.jc().PREFERRED_SIZE)).addGroup(GroupLayout_S.jc().Alignment.LEADING, jPanel1Layout.createSequentialGroup().addComponent(Self.jLabel4_ImageUnifierJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, 96, GroupLayout_S.jc().PREFERRED_SIZE)).addComponent(Self.avgRatioJTextField_ImageUnifierJPanel, GroupLayout_S.jc().Alignment.LEADING, GroupLayout_S.jc().DEFAULT_SIZE, 151, JShort_S.jc().MAX_VALUE).addComponent(Self.jLabel6_ImageUnifierJPanel, GroupLayout_S.jc().Alignment.LEADING, GroupLayout_S.jc().DEFAULT_SIZE, 151, JShort_S.jc().MAX_VALUE).addComponent(Self.cellRatioJTextField_ImageUnifierJPanel, GroupLayout_S.jc().Alignment.LEADING, GroupLayout_S.jc().DEFAULT_SIZE, 151, JShort_S.jc().MAX_VALUE).addComponent(Self.jLabel5_ImageUnifierJPanel, GroupLayout_S.jc().Alignment.LEADING, GroupLayout_S.jc().DEFAULT_SIZE, 151, JShort_S.jc().MAX_VALUE).addComponent(Self.cellHeightJTextField_ImageUnifierJPanel, GroupLayout_S.jc().Alignment.LEADING, GroupLayout_S.jc().DEFAULT_SIZE, 151, JShort_S.jc().MAX_VALUE).addComponent(Self.cellWidthJTextField_ImageUnifierJPanel, GroupLayout_S.jc().Alignment.LEADING, GroupLayout_S.jc().DEFAULT_SIZE, 151, JShort_S.jc().MAX_VALUE).addComponent(Self.jButton2_ImageUnifierJPanel, GroupLayout_S.jc().Alignment.LEADING, GroupLayout_S.jc().DEFAULT_SIZE, 151, JShort_S.jc().MAX_VALUE).addGroup(GroupLayout_S.jc().Alignment.LEADING, jPanel1Layout.createSequentialGroup().addGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.jLabel2_ImageUnifierJPanel).addComponent(Self.jLabel1_ImageUnifierJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.rowsJTextField_ImageUnifierJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 103, JShort_S.jc().MAX_VALUE).addGroup(jPanel1Layout.createSequentialGroup().addComponent(Self.columnsJTextField_ImageUnifierJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 102, JShort_S.jc().MAX_VALUE).addGap(1, 1, 1)))).addComponent(Self.jButtonOrder_ImageUnifierJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 151, JShort_S.jc().MAX_VALUE)).addContainerGap()))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addContainerGap().addComponent(Self.jButton1_ImageUnifierJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.upJButton_ImageUnifierJPanel).addComponent(Self.downJButton_ImageUnifierJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jButtonOrder_ImageUnifierJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.fudgeItJButton_ImageUnifierJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel2_ImageUnifierJPanel).addComponent(Self.columnsJTextField_ImageUnifierJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel1_ImageUnifierJPanel).addComponent(Self.rowsJTextField_ImageUnifierJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jLabel3_ImageUnifierJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.cellWidthJTextField_ImageUnifierJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jLabel4_ImageUnifierJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.cellHeightJTextField_ImageUnifierJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jButton2_ImageUnifierJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jLabel5_ImageUnifierJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addComponent(Self.cellRatioJTextField_ImageUnifierJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addGap(7, 7, 7).addComponent(Self.jLabel6_ImageUnifierJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.avgRatioJTextField_ImageUnifierJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addGap(66, 66, 66)))
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.jScrollPane1_ImageUnifierJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 84, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jPanel1_ImageUnifierJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jScrollPane2_ImageUnifierJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 527, JShort_S.jc().MAX_VALUE)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(GroupLayout_S.jc().Alignment.TRAILING, layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.TRAILING).addComponent(Self.jPanel1_ImageUnifierJPanel, GroupLayout_S.jc().Alignment.LEADING, 0, 445, JShort_S.jc().MAX_VALUE).addComponent(Self.jScrollPane2_ImageUnifierJPanel, GroupLayout_S.jc().Alignment.LEADING, GroupLayout_S.jc().DEFAULT_SIZE, 445, JShort_S.jc().MAX_VALUE).addComponent(Self.jScrollPane1_ImageUnifierJPanel, GroupLayout_S.jc().Alignment.LEADING, GroupLayout_S.jc().DEFAULT_SIZE, 445, JShort_S.jc().MAX_VALUE)).addContainerGap()))
    End Method
    

    Method jButton2ActionPerformed(evt:ActionEvent)
        Self.updateOnPropertiesChange()
    End Method
    

    Method columnsJTextFieldKeyPressed(evt:KeyEvent)
    End Method
    

    Method columnsJTextFieldKeyTyped(evt:KeyEvent)
    End Method
    

    Method columnsJTextFieldPropertyChange(evt:PropertyChangeEvent)
    End Method
    

    Method fudgeItJButtonActionPerformed(evt:ActionEvent)
        Self.updateImageWithFudgedImages()
    End Method
    

    Method cellHeightJTextFieldActionPerformed(evt:ActionEvent)
        Self.updateOnPropertiesChange()
    End Method
    

    Method cellWidthJTextFieldActionPerformed(evt:ActionEvent)
        Self.updateOnPropertiesChange()
    End Method
    

    Method columnsJTextFieldActionPerformed(evt:ActionEvent)
        Self.updateOnPropertiesChange()
    End Method
    

    Method rowsJTextFieldActionPerformed(evt:ActionEvent)
        Self.updateOnPropertiesChange()
    End Method
    

    Method jButton1ActionPerformed(evt:ActionEvent)
        Try
            Local fileArray:File[] = Self.imageProcessorInput_ImageUnifierJPanel_t.getFiles()
            Local file_l:File = fileArray[0]
            Local filePath:String = file_l.getAbsolutePath()
            Local extensionIndex:Int = JR.indexOf(filePath, Self.imageStrings_ImageUnifierJPanel_t.PNG_EXTENSION)
            filePath = New StringMaker.jinit_StringMaker().append((filePath)[0..extensionIndex]).append(CommonSeps_S.getInstance().UNDERSCORE).appendint(Int(Self.imageUnifierProperties_ImageUnifierJPanel_t.getColumns())).append("_By_").appendint(Int(Self.imageUnifierProperties_ImageUnifierJPanel_t.getRows())).append("_Unified").append(Self.imageStrings_ImageUnifierJPanel_t.PNG_EXTENSION).toString()
            Self.logUtil_t.putF("New File Path: " + filePath, Self, StringUtil_S.getInstance().EMPTY_STRING)
            Local outputFile:File = New File.jinit_File(filePath)
            ImagePersistanceUtil_S.getInstance().saveWithBatik(FileWrapperUtil_S.wrapFile(outputFile), Self.result_ImageUnifierJPanel)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageUnifierJPanel_t.EXCEPTION, Self, "jButton1ActionPerformed", e)
        End Try
    End Method
    

    Method downJButtonActionPerformed(evt:ActionEvent)
        Local index:Int = Self.imageJList_ImageUnifierJPanel.getSelectedIndex()
        Local defaultListModel_l:DefaultListModel = DefaultListModel(Self.imageJList_ImageUnifierJPanel.getModel())
        If (index >= 0) And ((index + 1) < defaultListModel_l.size()) Then
            Local indexedImageIcon:ImageIconUnique = ImageIconUnique(defaultListModel_l.remove(index))
            defaultListModel_l.insertElementAt(indexedImageIcon, index + 1)
            Self.imageJList_ImageUnifierJPanel.setSelectedIndex(index + 1)
            Self.updateImage()
        End If
    End Method
    

    Method upJButtonActionPerformed(evt:ActionEvent)
        Local index:Int = Self.imageJList_ImageUnifierJPanel.getSelectedIndex()
        If index > 0 Then
            Local defaultListModel_l:DefaultListModel = DefaultListModel(Self.imageJList_ImageUnifierJPanel.getModel())
            Local indexedImageIcon:ImageIconUnique = ImageIconUnique(defaultListModel_l.remove(index))
            defaultListModel_l.insertElementAt(indexedImageIcon, index - 1)
            Self.imageJList_ImageUnifierJPanel.setSelectedIndex(index - 1)
            Self.updateImage()
        End If
    End Method
    

    Method jButtonOrderActionPerformed(evt:ActionEvent)
        Local defaultListModel_l:DefaultListModel = DefaultListModel(Self.imageJList_ImageUnifierJPanel.getModel())
        Local size:Int = defaultListModel_l.size()
        Local last:Int = size - 1
        If 1 Then
            Local index:Int = last
            #jl4
            While index >= 0
            Local indexedImageIcon:ImageIconUnique = ImageIconUnique(defaultListModel_l.remove(last))
            defaultListModel_l.insertElementAt(indexedImageIcon, last - index)
                index :- 1
            Wend
        End If
        If size > 0 Then
            Self.imageJList_ImageUnifierJPanel.setSelectedIndex(0)
            Self.updateImage()
        End If
    End Method
    

    Method getImageProcessorInput:ImageProcessorInput()
        Return Self.imageProcessorInput_ImageUnifierJPanel_t
    End Method
    

    Method setImageProcessorInput(imageProcessorInput_l:ImageProcessorInput)
        Self.imageProcessorInput_ImageUnifierJPanel_t = imageProcessorInput_l
        Self.init()
    End Method
End Type

Type ImageUnifierJPanel_S
    Global jinst:ImageUnifierJPanel_S

    Function jc:ImageUnifierJPanel_S()
        If jinst = Null Then
            jinst = New ImageUnifierJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type ImageUnifierJPanel_j1 Extends ActionListener
    Field jouter:ImageUnifierJPanel

    Method jinit_ImageUnifierJPanel_j1:ImageUnifierJPanel_j1(jouter:ImageUnifierJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.jButton1ActionPerformed(evt)
            End Method
End Type

Type ImageUnifierJPanel_j2 Extends ActionListener
    Field jouter:ImageUnifierJPanel

    Method jinit_ImageUnifierJPanel_j2:ImageUnifierJPanel_j2(jouter:ImageUnifierJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.upJButtonActionPerformed(evt)
            End Method
End Type

Type ImageUnifierJPanel_j3 Extends ActionListener
    Field jouter:ImageUnifierJPanel

    Method jinit_ImageUnifierJPanel_j3:ImageUnifierJPanel_j3(jouter:ImageUnifierJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.downJButtonActionPerformed(evt)
            End Method
End Type

Type ImageUnifierJPanel_j4 Extends ActionListener
    Field jouter:ImageUnifierJPanel

    Method jinit_ImageUnifierJPanel_j4:ImageUnifierJPanel_j4(jouter:ImageUnifierJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.fudgeItJButtonActionPerformed(evt)
            End Method
End Type

Type ImageUnifierJPanel_j5 Extends ActionListener
    Field jouter:ImageUnifierJPanel

    Method jinit_ImageUnifierJPanel_j5:ImageUnifierJPanel_j5(jouter:ImageUnifierJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.columnsJTextFieldActionPerformed(evt)
            End Method
End Type

Type ImageUnifierJPanel_j6 Extends PropertyChangeListener
    Field jouter:ImageUnifierJPanel

    Method jinit_ImageUnifierJPanel_j6:ImageUnifierJPanel_j6(jouter:ImageUnifierJPanel)
        Self.jouter = jouter
        Self.jinit_PropertyChangeListener()
        Return Self
    End Method


            Method propertyChange(evt:PropertyChangeEvent)
                Self.jouter.columnsJTextFieldPropertyChange(evt)
            End Method
End Type

Type ImageUnifierJPanel_j7 Extends KeyAdapter
    Field jouter:ImageUnifierJPanel

    Method jinit_ImageUnifierJPanel_j7:ImageUnifierJPanel_j7(jouter:ImageUnifierJPanel)
        Self.jouter = jouter
        Self.jinit_KeyAdapter()
        Return Self
    End Method


            Method keyPressed(evt:KeyEvent)
                Self.jouter.columnsJTextFieldKeyPressed(evt)
            End Method


            Method keyTyped(evt:KeyEvent)
                Self.jouter.columnsJTextFieldKeyTyped(evt)
            End Method
End Type

Type ImageUnifierJPanel_j8 Extends ActionListener
    Field jouter:ImageUnifierJPanel

    Method jinit_ImageUnifierJPanel_j8:ImageUnifierJPanel_j8(jouter:ImageUnifierJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.rowsJTextFieldActionPerformed(evt)
            End Method
End Type

Type ImageUnifierJPanel_j9 Extends ActionListener
    Field jouter:ImageUnifierJPanel

    Method jinit_ImageUnifierJPanel_j9:ImageUnifierJPanel_j9(jouter:ImageUnifierJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.cellWidthJTextFieldActionPerformed(evt)
            End Method
End Type

Type ImageUnifierJPanel_j10 Extends ActionListener
    Field jouter:ImageUnifierJPanel

    Method jinit_ImageUnifierJPanel_j10:ImageUnifierJPanel_j10(jouter:ImageUnifierJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.cellHeightJTextFieldActionPerformed(evt)
            End Method
End Type

Type ImageUnifierJPanel_j11 Extends ActionListener
    Field jouter:ImageUnifierJPanel

    Method jinit_ImageUnifierJPanel_j11:ImageUnifierJPanel_j11(jouter:ImageUnifierJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.jButton2ActionPerformed(evt)
            End Method
End Type

Type ImageUnifierJPanel_j12 Extends ActionListener
    Field jouter:ImageUnifierJPanel

    Method jinit_ImageUnifierJPanel_j12:ImageUnifierJPanel_j12(jouter:ImageUnifierJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.jButtonOrderActionPerformed(evt)
            End Method
End Type

