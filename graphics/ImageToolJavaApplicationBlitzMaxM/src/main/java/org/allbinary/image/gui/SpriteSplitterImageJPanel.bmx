' Generated Code Do Not Modify
' package org.allbinary.image.gui
' juses JPanel ImageProcessedVisitor LogUtil CommonStrings CommonSeps ImageStrings ImageProcessorInput BufferedImage Exception Thread SpriteSplitterUtil JInteger JCheckBox JTextField JLabel Graphics JButton JComboBox DefaultComboBoxModel ActionListener ActionEvent CommonPhoneStrings GroupLayout JShort LayoutStyle File StringMaker ImageIO RenderedImage StringUtil IOException

Type SpriteSplitterImageJPanel Extends JPanel Implements ImageProcessedVisitor
    Field logUtil_t:LogUtil
    Field commonStrings_SpriteSplitterImageJPanel_t:CommonStrings
    Field commonSeps_SpriteSplitterImageJPanel_t:CommonSeps
    Field imageStrings_SpriteSplitterImageJPanel_t:ImageStrings
    Field imageProcessorInput_SpriteSplitterImageJPanel_t:ImageProcessorInput
    Field result_SpriteSplitterImageJPanel:BufferedImage
    Field generateJButton_SpriteSplitterImageJPanel:JButton
    Field heightReductionTextField_SpriteSplitterImageJPanel:JTextField
    Field increaseHeightTextField_SpriteSplitterImageJPanel:JTextField
    Field increaseWidthTextField_SpriteSplitterImageJPanel:JTextField
    Field jLabel1_SpriteSplitterImageJPanel:JLabel
    Field jLabel2_SpriteSplitterImageJPanel:JLabel
    Field jLabel3_SpriteSplitterImageJPanel:JLabel
    Field jLabel4_SpriteSplitterImageJPanel:JLabel
    Field jLabel5_SpriteSplitterImageJPanel:JLabel
    Field jLabel6_SpriteSplitterImageJPanel:JLabel
    Field jLabel7_SpriteSplitterImageJPanel:JLabel
    Field jLabel8_SpriteSplitterImageJPanel:JLabel
    Field jPanel1_SpriteSplitterImageJPanel:JPanel
    Field jPanel2_SpriteSplitterImageJPanel:JPanel
    Field spriteTypeJComboBox_SpriteSplitterImageJPanel:JComboBox
    Field totalAnimationsJComboBox_SpriteSplitterImageJPanel:JComboBox
    Field totalFramesJComboBox_SpriteSplitterImageJPanel:JComboBox
    Field widthReductionTextField_SpriteSplitterImageJPanel:JTextField
    Field writeOverOriginalJCheckBox_SpriteSplitterImageJPanel:JCheckBox

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SpriteSplitterImageJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_SpriteSplitterImageJPanel_t = CommonStrings_S.getInstance()
        Self.commonSeps_SpriteSplitterImageJPanel_t = CommonSeps_S.getInstance()
        Self.imageStrings_SpriteSplitterImageJPanel_t = ImageStrings_S.getInstance()
    End Method
    

    Method jinit_SpriteSplitterImageJPanel:SpriteSplitterImageJPanel(imageProcessorInput_l:ImageProcessorInput)
        Self.jinit_JPanel()
        Self.jfields_SpriteSplitterImageJPanel()
        Self.initComponents()
        Self.imageProcessorInput_SpriteSplitterImageJPanel_t = imageProcessorInput_l
        Return Self
    End Method
    

    Method process()
        New SpriteSplitterImageJPanel_j1.jinit_SpriteSplitterImageJPanel_j1(Self).start()
    End Method
    

    Method initComponents()
        Self.writeOverOriginalJCheckBox_SpriteSplitterImageJPanel = New JCheckBox.jinit_JCheckBox()
        Self.widthReductionTextField_SpriteSplitterImageJPanel = New JTextField.jinit_JTextField()
        Self.jLabel5_SpriteSplitterImageJPanel = New JLabel.jinit_JLabel()
        Self.jPanel1_SpriteSplitterImageJPanel = New SpriteSplitterImageJPanel_j2.jinit_SpriteSplitterImageJPanel_j2(Self)
        Self.jLabel4_SpriteSplitterImageJPanel = New JLabel.jinit_JLabel()
        Self.jLabel6_SpriteSplitterImageJPanel = New JLabel.jinit_JLabel()
        Self.heightReductionTextField_SpriteSplitterImageJPanel = New JTextField.jinit_JTextField()
        Self.generateJButton_SpriteSplitterImageJPanel = New JButton.jinit_JButton()
        Self.jPanel2_SpriteSplitterImageJPanel = New JPanel.jinit_JPanel()
        Self.jLabel1_SpriteSplitterImageJPanel = New JLabel.jinit_JLabel()
        Self.totalFramesJComboBox_SpriteSplitterImageJPanel = New JComboBox.jinit_JComboBox()
        Local size:Int = 70
        Local animationStringArray2:String[] = New String[size - 1]
        If 1 Then
            Local index:Int = 1
            #jl1
            While index < size
            animationStringArray2[index - 1] = JInteger_S.toString(index)
                index :+ 1
            Wend
        End If
        Self.totalFramesJComboBox_SpriteSplitterImageJPanel.setModel(New DefaultComboBoxModel.jinit_DefaultComboBoxModel(animationStringArray2))
        Self.jLabel2_SpriteSplitterImageJPanel = New JLabel.jinit_JLabel()
        Self.totalAnimationsJComboBox_SpriteSplitterImageJPanel = New JComboBox.jinit_JComboBox()
        Local animationStringArray:String[] = New String[size - 1]
        If 1 Then
            Local index:Int = 1
            #jl2
            While index < size
            animationStringArray[index - 1] = JInteger_S.toString(index)
                index :+ 1
            Wend
        End If
        Self.totalAnimationsJComboBox_SpriteSplitterImageJPanel.setModel(New DefaultComboBoxModel.jinit_DefaultComboBoxModel(animationStringArray))
        Self.jLabel3_SpriteSplitterImageJPanel = New JLabel.jinit_JLabel()
        Self.spriteTypeJComboBox_SpriteSplitterImageJPanel = New JComboBox.jinit_JComboBox()
        Self.spriteTypeJComboBox_SpriteSplitterImageJPanel.setModel(New DefaultComboBoxModel.jinit_DefaultComboBoxModel([String(SpriteSplitterUtil_S.getInstance().DIRECTIONAL_ANIMATIONS), String(SpriteSplitterUtil_S.getInstance().HORIZONTAL_ANIMATIONS), String(SpriteSplitterUtil_S.getInstance().HORIZONTAL_SPRITE)]))
        Self.jLabel7_SpriteSplitterImageJPanel = New JLabel.jinit_JLabel()
        Self.increaseWidthTextField_SpriteSplitterImageJPanel = New JTextField.jinit_JTextField()
        Self.jLabel8_SpriteSplitterImageJPanel = New JLabel.jinit_JLabel()
        Self.increaseHeightTextField_SpriteSplitterImageJPanel = New JTextField.jinit_JTextField()
        Self.writeOverOriginalJCheckBox_SpriteSplitterImageJPanel.setText("Write Over Original")
        Self.writeOverOriginalJCheckBox_SpriteSplitterImageJPanel.addActionListener(New SpriteSplitterImageJPanel_j3.jinit_SpriteSplitterImageJPanel_j3(Self))
        Self.widthReductionTextField_SpriteSplitterImageJPanel.setText(CommonPhoneStrings_S.getInstance().ZERO)
        Self.widthReductionTextField_SpriteSplitterImageJPanel.addActionListener(New SpriteSplitterImageJPanel_j4.jinit_SpriteSplitterImageJPanel_j4(Self))
        Self.jLabel5_SpriteSplitterImageJPanel.setText("Less Width:")
        Self.jLabel4_SpriteSplitterImageJPanel.setText("Results:")
        Local jPanel1Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel1_SpriteSplitterImageJPanel)
        Self.jPanel1_SpriteSplitterImageJPanel.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addComponent(Self.jLabel4_SpriteSplitterImageJPanel).addGap(0, 0, JShort_S.jc().MAX_VALUE)))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addComponent(Self.jLabel4_SpriteSplitterImageJPanel).addGap(0, 184, JShort_S.jc().MAX_VALUE)))
        Self.jLabel6_SpriteSplitterImageJPanel.setText("Less Height:")
        Self.heightReductionTextField_SpriteSplitterImageJPanel.setText(CommonPhoneStrings_S.getInstance().ZERO)
        Self.generateJButton_SpriteSplitterImageJPanel.setText("Generate")
        Self.generateJButton_SpriteSplitterImageJPanel.addActionListener(New SpriteSplitterImageJPanel_j5.jinit_SpriteSplitterImageJPanel_j5(Self))
        Self.jLabel1_SpriteSplitterImageJPanel.setText("Row Total:")
        Self.totalFramesJComboBox_SpriteSplitterImageJPanel.setSelectedIndex(1)
        Self.totalFramesJComboBox_SpriteSplitterImageJPanel.addActionListener(New SpriteSplitterImageJPanel_j6.jinit_SpriteSplitterImageJPanel_j6(Self))
        Self.jLabel2_SpriteSplitterImageJPanel.setText("Column Total :")
        Self.totalAnimationsJComboBox_SpriteSplitterImageJPanel.setSelectedIndex(3)
        Self.totalAnimationsJComboBox_SpriteSplitterImageJPanel.addActionListener(New SpriteSplitterImageJPanel_j7.jinit_SpriteSplitterImageJPanel_j7(Self))
        Self.jLabel3_SpriteSplitterImageJPanel.setText("Type:")
        Self.spriteTypeJComboBox_SpriteSplitterImageJPanel.addActionListener(New SpriteSplitterImageJPanel_j8.jinit_SpriteSplitterImageJPanel_j8(Self))
        Local jPanel2Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel2_SpriteSplitterImageJPanel)
        Self.jPanel2_SpriteSplitterImageJPanel.setLayout(jPanel2Layout)
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(GroupLayout_S.jc().Alignment.TRAILING, jPanel2Layout.createSequentialGroup().addContainerGap().addComponent(Self.jLabel1_SpriteSplitterImageJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.totalFramesJComboBox_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 48, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jLabel2_SpriteSplitterImageJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.totalAnimationsJComboBox_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 39, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jLabel3_SpriteSplitterImageJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.spriteTypeJComboBox_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 172, GroupLayout_S.jc().PREFERRED_SIZE).addContainerGap(GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(jPanel2Layout.createSequentialGroup().addContainerGap(GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addGroup(jPanel2Layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel1_SpriteSplitterImageJPanel).addComponent(Self.totalFramesJComboBox_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.jLabel2_SpriteSplitterImageJPanel).addComponent(Self.totalAnimationsJComboBox_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.jLabel3_SpriteSplitterImageJPanel).addComponent(Self.spriteTypeJComboBox_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE))))
        Self.jLabel7_SpriteSplitterImageJPanel.setText("More Width:")
        Self.increaseWidthTextField_SpriteSplitterImageJPanel.setText(CommonPhoneStrings_S.getInstance().ZERO)
        Self.increaseWidthTextField_SpriteSplitterImageJPanel.addActionListener(New SpriteSplitterImageJPanel_j9.jinit_SpriteSplitterImageJPanel_j9(Self))
        Self.jLabel8_SpriteSplitterImageJPanel.setText("More Height:")
        Self.increaseHeightTextField_SpriteSplitterImageJPanel.setText(CommonPhoneStrings_S.getInstance().ZERO)
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.jPanel2_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 415, JShort_S.jc().MAX_VALUE).addGap(78, 78, 78)).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.jPanel1_SpriteSplitterImageJPanel, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.writeOverOriginalJCheckBox_SpriteSplitterImageJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.generateJButton_SpriteSplitterImageJPanel)).addGroup(layout.createSequentialGroup().addComponent(Self.jLabel5_SpriteSplitterImageJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.widthReductionTextField_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 41, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jLabel6_SpriteSplitterImageJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.heightReductionTextField_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 46, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jLabel7_SpriteSplitterImageJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.increaseWidthTextField_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 41, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jLabel8_SpriteSplitterImageJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.increaseHeightTextField_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 46, GroupLayout_S.jc().PREFERRED_SIZE))).addGap(0, 0, JShort_S.jc().MAX_VALUE))).addContainerGap()))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.jPanel2_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel7_SpriteSplitterImageJPanel).addComponent(Self.increaseWidthTextField_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 22, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.jLabel8_SpriteSplitterImageJPanel).addComponent(Self.increaseHeightTextField_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel5_SpriteSplitterImageJPanel).addComponent(Self.widthReductionTextField_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 22, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.jLabel6_SpriteSplitterImageJPanel).addComponent(Self.heightReductionTextField_SpriteSplitterImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE))).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.writeOverOriginalJCheckBox_SpriteSplitterImageJPanel).addComponent(Self.generateJButton_SpriteSplitterImageJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jPanel1_SpriteSplitterImageJPanel, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
    End Method
    

    Method writeOverOriginalJCheckBoxActionPerformed(evt:ActionEvent)
    End Method
    

    Method generateJButtonActionPerformed(evt:ActionEvent)
        Self.process()
    End Method
    

    Method spriteTypeJComboBoxActionPerformed(evt:ActionEvent)
        Local spriteSplitterUtil_l:SpriteSplitterUtil = SpriteSplitterUtil_S.getInstance()
        Self.jLabel1_SpriteSplitterImageJPanel.setText(spriteSplitterUtil_l.ANIMATIONS_LABELS[Self.spriteTypeJComboBox_SpriteSplitterImageJPanel.getSelectedIndex()])
        Self.jLabel2_SpriteSplitterImageJPanel.setText(spriteSplitterUtil_l.ANIMATIONS_LABELS[Self.spriteTypeJComboBox_SpriteSplitterImageJPanel.getSelectedIndex() + 1])
    End Method
    

    Method totalAnimationsJComboBoxActionPerformed(evt:ActionEvent)
    End Method
    

    Method totalFramesJComboBoxActionPerformed(evt:ActionEvent)
    End Method
    

    Method widthReductionTextFieldActionPerformed(evt:ActionEvent)
    End Method
    

    Method increaseWidthTextFieldActionPerformed(evt:ActionEvent)
    End Method
    

    Method getImageProcessorInput:ImageProcessorInput()
        Return Self.imageProcessorInput_SpriteSplitterImageJPanel_t
    End Method
    

    Method setImageProcessorInput(imageProcessorInput_l:ImageProcessorInput)
        Self.imageProcessorInput_SpriteSplitterImageJPanel_t = imageProcessorInput_l
    End Method
    

    Method visit(generatedBufferedImage:BufferedImage, name:String, index:Int)
        Self.logUtil_t.putF(Self.commonStrings_SpriteSplitterImageJPanel_t.VISIT, Self, Self.commonStrings_SpriteSplitterImageJPanel_t.VISIT)
        Self.result_SpriteSplitterImageJPanel = generatedBufferedImage
        Self.getParent().repaint()
        Local file_l:File = Self.imageProcessorInput_SpriteSplitterImageJPanel_t.getFiles()[index]
        If (Not Self.writeOverOriginalJCheckBox_SpriteSplitterImageJPanel.isSelected()) Then
            Local filePath:String = file_l.getAbsolutePath()
            Local extensionIndex:Int = JR.indexOf(filePath, Self.imageStrings_SpriteSplitterImageJPanel_t.PNG_EXTENSION)
            filePath = New StringMaker.jinit_StringMaker().append((filePath)[0..extensionIndex]).append(Self.commonSeps_SpriteSplitterImageJPanel_t.UNDERSCORE).append(name).append(Self.imageStrings_SpriteSplitterImageJPanel_t.PNG_EXTENSION).toString()
            file_l = New File.jinit_File(filePath)
        End If
        Local isWritten:Int = ImageIO_S.write(RenderedImage(Self.result_SpriteSplitterImageJPanel), Self.imageStrings_SpriteSplitterImageJPanel_t.PNG, file_l)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("File: ").append(StringUtil_S.getInstance().toString(file_l)).append(" Wrote: ").appendboolean(isWritten).toString(), Self, Self.commonStrings_SpriteSplitterImageJPanel_t.RUN)
    End Method
End Type

Type SpriteSplitterImageJPanel_S
    Global jinst:SpriteSplitterImageJPanel_S

    Function jc:SpriteSplitterImageJPanel_S()
        If jinst = Null Then
            jinst = New SpriteSplitterImageJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type SpriteSplitterImageJPanel_j1 Extends Thread
    Field jouter:SpriteSplitterImageJPanel

    Method jinit_SpriteSplitterImageJPanel_j1:SpriteSplitterImageJPanel_j1(jouter:SpriteSplitterImageJPanel)
        Self.jouter = jouter
        Self.jinit_Thread()
        Return Self
    End Method


            Method run()
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                Try
                    Local spriteSplitterUtil_l:SpriteSplitterUtil = SpriteSplitterUtil_S.getInstance()
                    Local spriteType:String = String(Self.jouter.spriteTypeJComboBox_SpriteSplitterImageJPanel.getSelectedItem())
                    Local totalFrames:JInteger = JInteger_S.valueOf(String(Self.jouter.totalFramesJComboBox_SpriteSplitterImageJPanel.getSelectedItem()))
                    Local totalAnimations:JInteger = JInteger_S.valueOf(String(Self.jouter.totalAnimationsJComboBox_SpriteSplitterImageJPanel.getSelectedItem()))
                    Local widthReduction:Int = JInteger_S.valueOf(Self.jouter.widthReductionTextField_SpriteSplitterImageJPanel.getText())
                    Local heightReduction:Int = JInteger_S.valueOf(Self.jouter.heightReductionTextField_SpriteSplitterImageJPanel.getText())
                    Local increaseWidth:Int = JInteger_S.valueOf(Self.jouter.increaseWidthTextField_SpriteSplitterImageJPanel.getText())
                    Local increaseHeight:Int = JInteger_S.valueOf(Self.jouter.increaseHeightTextField_SpriteSplitterImageJPanel.getText())
                    spriteSplitterUtil_l.process(Self.jouter.getImageProcessorInput(), totalFrames, totalAnimations, widthReduction, heightReduction, increaseWidth, increaseHeight, spriteType, Self.jouter)
                Catch e:Exception
                    logUtil_l.put(Self.jouter.commonStrings_SpriteSplitterImageJPanel_t.EXCEPTION, Self, Self.jouter.commonStrings_SpriteSplitterImageJPanel_t.RUN, e)
                End Try
            End Method
End Type

Type SpriteSplitterImageJPanel_j2 Extends JPanel
    Field jouter:SpriteSplitterImageJPanel

    Method jinit_SpriteSplitterImageJPanel_j2:SpriteSplitterImageJPanel_j2(jouter:SpriteSplitterImageJPanel)
        Self.jouter = jouter
        Self.jinit_JPanel()
        Return Self
    End Method


            Method paint(graphics_l:Graphics)
                If Self.jouter.result_SpriteSplitterImageJPanel <> Null Then
                    graphics_l.drawImage(Self.jouter.result_SpriteSplitterImageJPanel, 0, 0, Self.jouter.result_SpriteSplitterImageJPanel.getWidth(Null), Self.jouter.result_SpriteSplitterImageJPanel.getHeight(Null), Null)
                End If
            End Method
End Type

Type SpriteSplitterImageJPanel_j3 Extends ActionListener
    Field jouter:SpriteSplitterImageJPanel

    Method jinit_SpriteSplitterImageJPanel_j3:SpriteSplitterImageJPanel_j3(jouter:SpriteSplitterImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.writeOverOriginalJCheckBoxActionPerformed(evt)
            End Method
End Type

Type SpriteSplitterImageJPanel_j4 Extends ActionListener
    Field jouter:SpriteSplitterImageJPanel

    Method jinit_SpriteSplitterImageJPanel_j4:SpriteSplitterImageJPanel_j4(jouter:SpriteSplitterImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.widthReductionTextFieldActionPerformed(evt)
            End Method
End Type

Type SpriteSplitterImageJPanel_j5 Extends ActionListener
    Field jouter:SpriteSplitterImageJPanel

    Method jinit_SpriteSplitterImageJPanel_j5:SpriteSplitterImageJPanel_j5(jouter:SpriteSplitterImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.generateJButtonActionPerformed(evt)
            End Method
End Type

Type SpriteSplitterImageJPanel_j6 Extends ActionListener
    Field jouter:SpriteSplitterImageJPanel

    Method jinit_SpriteSplitterImageJPanel_j6:SpriteSplitterImageJPanel_j6(jouter:SpriteSplitterImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.totalFramesJComboBoxActionPerformed(evt)
            End Method
End Type

Type SpriteSplitterImageJPanel_j7 Extends ActionListener
    Field jouter:SpriteSplitterImageJPanel

    Method jinit_SpriteSplitterImageJPanel_j7:SpriteSplitterImageJPanel_j7(jouter:SpriteSplitterImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.totalAnimationsJComboBoxActionPerformed(evt)
            End Method
End Type

Type SpriteSplitterImageJPanel_j8 Extends ActionListener
    Field jouter:SpriteSplitterImageJPanel

    Method jinit_SpriteSplitterImageJPanel_j8:SpriteSplitterImageJPanel_j8(jouter:SpriteSplitterImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.spriteTypeJComboBoxActionPerformed(evt)
            End Method
End Type

Type SpriteSplitterImageJPanel_j9 Extends ActionListener
    Field jouter:SpriteSplitterImageJPanel

    Method jinit_SpriteSplitterImageJPanel_j9:SpriteSplitterImageJPanel_j9(jouter:SpriteSplitterImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.increaseWidthTextFieldActionPerformed(evt)
            End Method
End Type

