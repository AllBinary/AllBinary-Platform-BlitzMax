' Generated Code Do Not Modify
' package org.allbinary.image.gui
' juses JPanel ImageProcessedVisitor LogUtil CommonStrings CommonSeps ImageStrings ImageProcessorInput BufferedImage Exception Thread CanvasTrimUtil CanvasExpandUtil JInteger JCheckBox Graphics JButton JLabel JTextField ActionListener ActionEvent GroupLayout JShort CommonPhoneStrings LayoutStyle File StringMaker ImageIO RenderedImage StringUtil IOException

Type CanvasImageJPanel Extends JPanel Implements ImageProcessedVisitor
    Field logUtil_t:LogUtil
    Field commonStrings_CanvasImageJPanel_t:CommonStrings
    Field commonSeps_CanvasImageJPanel_t:CommonSeps
    Field imageStrings_CanvasImageJPanel_t:ImageStrings
    Field imageProcessorInput_CanvasImageJPanel_t:ImageProcessorInput
    Field result_CanvasImageJPanel:BufferedImage
    Field generateJButton_CanvasImageJPanel:JButton
    Field heightReductionTextField_CanvasImageJPanel:JTextField
    Field heightReductionTextField1_CanvasImageJPanel:JTextField
    Field jLabel4_CanvasImageJPanel:JLabel
    Field jLabel5_CanvasImageJPanel:JLabel
    Field jLabel6_CanvasImageJPanel:JLabel
    Field jLabel7_CanvasImageJPanel:JLabel
    Field jLabel8_CanvasImageJPanel:JLabel
    Field jPanel1_CanvasImageJPanel:JPanel
    Field jPanel2_CanvasImageJPanel:JPanel
    Field widthReductionTextField_CanvasImageJPanel:JTextField
    Field widthReductionTextField1_CanvasImageJPanel:JTextField
    Field writeOverOriginalJCheckBox_CanvasImageJPanel:JCheckBox

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CanvasImageJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_CanvasImageJPanel_t = CommonStrings_S.getInstance()
        Self.commonSeps_CanvasImageJPanel_t = CommonSeps_S.getInstance()
        Self.imageStrings_CanvasImageJPanel_t = ImageStrings_S.getInstance()
    End Method
    

    Method jinit_CanvasImageJPanel:CanvasImageJPanel(imageProcessorInput_l:ImageProcessorInput)
        Self.jinit_JPanel()
        Self.jfields_CanvasImageJPanel()
        Self.initComponents()
        Self.imageProcessorInput_CanvasImageJPanel_t = imageProcessorInput_l
        Return Self
    End Method
    

    Method process()
        New CanvasImageJPanel_j1.jinit_CanvasImageJPanel_j1(Self).start()
    End Method
    

    Method initComponents()
        Self.writeOverOriginalJCheckBox_CanvasImageJPanel = New JCheckBox.jinit_JCheckBox()
        Self.jPanel1_CanvasImageJPanel = New CanvasImageJPanel_j2.jinit_CanvasImageJPanel_j2(Self)
        Self.generateJButton_CanvasImageJPanel = New JButton.jinit_JButton()
        Self.jLabel4_CanvasImageJPanel = New JLabel.jinit_JLabel()
        Self.jPanel2_CanvasImageJPanel = New JPanel.jinit_JPanel()
        Self.jLabel5_CanvasImageJPanel = New JLabel.jinit_JLabel()
        Self.widthReductionTextField_CanvasImageJPanel = New JTextField.jinit_JTextField()
        Self.jLabel6_CanvasImageJPanel = New JLabel.jinit_JLabel()
        Self.heightReductionTextField_CanvasImageJPanel = New JTextField.jinit_JTextField()
        Self.widthReductionTextField1_CanvasImageJPanel = New JTextField.jinit_JTextField()
        Self.jLabel7_CanvasImageJPanel = New JLabel.jinit_JLabel()
        Self.jLabel8_CanvasImageJPanel = New JLabel.jinit_JLabel()
        Self.heightReductionTextField1_CanvasImageJPanel = New JTextField.jinit_JTextField()
        Self.writeOverOriginalJCheckBox_CanvasImageJPanel.setSelected(True)
        Self.writeOverOriginalJCheckBox_CanvasImageJPanel.setText("Write Over Original")
        Self.writeOverOriginalJCheckBox_CanvasImageJPanel.addActionListener(New CanvasImageJPanel_j3.jinit_CanvasImageJPanel_j3(Self))
        Local jPanel1Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel1_CanvasImageJPanel)
        Self.jPanel1_CanvasImageJPanel.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 0, JShort_S.jc().MAX_VALUE))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 196, JShort_S.jc().MAX_VALUE))
        Self.generateJButton_CanvasImageJPanel.setText("Generate")
        Self.generateJButton_CanvasImageJPanel.addActionListener(New CanvasImageJPanel_j4.jinit_CanvasImageJPanel_j4(Self))
        Self.jLabel4_CanvasImageJPanel.setText("Results:")
        Self.jLabel5_CanvasImageJPanel.setText("Right:")
        Self.widthReductionTextField_CanvasImageJPanel.setText(CommonPhoneStrings_S.getInstance().ZERO)
        Self.widthReductionTextField_CanvasImageJPanel.addActionListener(New CanvasImageJPanel_j5.jinit_CanvasImageJPanel_j5(Self))
        Self.jLabel6_CanvasImageJPanel.setText("Bottom")
        Self.heightReductionTextField_CanvasImageJPanel.setText(CommonPhoneStrings_S.getInstance().ZERO)
        Self.widthReductionTextField1_CanvasImageJPanel.setText(CommonPhoneStrings_S.getInstance().ZERO)
        Self.widthReductionTextField1_CanvasImageJPanel.addActionListener(New CanvasImageJPanel_j6.jinit_CanvasImageJPanel_j6(Self))
        Self.jLabel7_CanvasImageJPanel.setText("Top")
        Self.jLabel8_CanvasImageJPanel.setText("Left:")
        Self.heightReductionTextField1_CanvasImageJPanel.setText(CommonPhoneStrings_S.getInstance().ZERO)
        Local jPanel2Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel2_CanvasImageJPanel)
        Self.jPanel2_CanvasImageJPanel.setLayout(jPanel2Layout)
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(jPanel2Layout.createSequentialGroup().addContainerGap().addComponent(Self.jLabel8_CanvasImageJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.widthReductionTextField1_CanvasImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 41, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jLabel5_CanvasImageJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.widthReductionTextField_CanvasImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 41, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jLabel7_CanvasImageJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.heightReductionTextField1_CanvasImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 46, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jLabel6_CanvasImageJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.heightReductionTextField_CanvasImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 46, GroupLayout_S.jc().PREFERRED_SIZE).addContainerGap(140, JShort_S.jc().MAX_VALUE)))
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(GroupLayout_S.jc().Alignment.TRAILING, jPanel2Layout.createSequentialGroup().addGap(0, 16, JShort_S.jc().MAX_VALUE).addGroup(jPanel2Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(jPanel2Layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel6_CanvasImageJPanel).addComponent(Self.heightReductionTextField_CanvasImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addGroup(jPanel2Layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel8_CanvasImageJPanel).addComponent(Self.widthReductionTextField1_CanvasImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 22, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.jLabel7_CanvasImageJPanel).addComponent(Self.heightReductionTextField1_CanvasImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addGroup(jPanel2Layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel5_CanvasImageJPanel).addComponent(Self.widthReductionTextField_CanvasImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 22, GroupLayout_S.jc().PREFERRED_SIZE)))))
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.jPanel2_CanvasImageJPanel, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addGap(78, 78, 78)).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(Self.jPanel1_CanvasImageJPanel, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.jLabel4_CanvasImageJPanel).addGroup(layout.createSequentialGroup().addComponent(Self.writeOverOriginalJCheckBox_CanvasImageJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.generateJButton_CanvasImageJPanel))).addGap(0, 0, JShort_S.jc().MAX_VALUE))).addContainerGap()))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.jPanel2_CanvasImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.generateJButton_CanvasImageJPanel).addComponent(Self.writeOverOriginalJCheckBox_CanvasImageJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jLabel4_CanvasImageJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.jPanel1_CanvasImageJPanel, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
    End Method
    

    Method writeOverOriginalJCheckBoxActionPerformed(evt:ActionEvent)
    End Method
    

    Method generateJButtonActionPerformed(evt:ActionEvent)
        Self.process()
    End Method
    

    Method widthReductionTextFieldActionPerformed(evt:ActionEvent)
    End Method
    

    Method widthReductionTextField1ActionPerformed(evt:ActionEvent)
    End Method
    

    Method getImageProcessorInput:ImageProcessorInput()
        Return Self.imageProcessorInput_CanvasImageJPanel_t
    End Method
    

    Method setImageProcessorInput(imageProcessorInput_l:ImageProcessorInput)
        Self.imageProcessorInput_CanvasImageJPanel_t = imageProcessorInput_l
    End Method
    

    Method visit(generatedBufferedImage:BufferedImage, name:String, index:Int)
        Self.logUtil_t.putF(Self.commonStrings_CanvasImageJPanel_t.VISIT, Self, Self.commonStrings_CanvasImageJPanel_t.VISIT)
        Self.result_CanvasImageJPanel = generatedBufferedImage
        Self.getParent().repaint()
        Local file_l:File = Self.imageProcessorInput_CanvasImageJPanel_t.getFiles()[index]
        If (Not Self.writeOverOriginalJCheckBox_CanvasImageJPanel.isSelected()) Then
            Local filePath:String = file_l.getAbsolutePath()
            Local extensionIndex:Int = JR.indexOf(filePath, Self.imageStrings_CanvasImageJPanel_t.PNG_EXTENSION)
            filePath = New StringMaker.jinit_StringMaker().append((filePath)[0..extensionIndex]).append(Self.commonSeps_CanvasImageJPanel_t.UNDERSCORE).append(name).append(Self.imageStrings_CanvasImageJPanel_t.PNG_EXTENSION).toString()
            file_l = New File.jinit_File(filePath)
        End If
        Local isWritten:Int = ImageIO_S.write(RenderedImage(Self.result_CanvasImageJPanel), Self.imageStrings_CanvasImageJPanel_t.PNG, file_l)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("File: ").append(StringUtil_S.getInstance().toString(file_l)).append(" Wrote: ").appendboolean(isWritten).toString(), Self, Self.commonStrings_CanvasImageJPanel_t.RUN)
    End Method
End Type

Type CanvasImageJPanel_S
    Global jinst:CanvasImageJPanel_S

    Function jc:CanvasImageJPanel_S()
        If jinst = Null Then
            jinst = New CanvasImageJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type CanvasImageJPanel_j1 Extends Thread
    Field jouter:CanvasImageJPanel

    Method jinit_CanvasImageJPanel_j1:CanvasImageJPanel_j1(jouter:CanvasImageJPanel)
        Self.jouter = jouter
        Self.jinit_Thread()
        Return Self
    End Method


            Method run()
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                Try
                    Local canvasTrimUtil_l:CanvasTrimUtil = CanvasTrimUtil_S.getInstance()
                    Local canvasExpandUtil_l:CanvasExpandUtil = CanvasExpandUtil_S.getInstance()
                    Local leftReduction:Int = JInteger_S.valueOf(Self.jouter.widthReductionTextField1_CanvasImageJPanel.getText())
                    Local topReduction:Int = JInteger_S.valueOf(Self.jouter.heightReductionTextField1_CanvasImageJPanel.getText())
                    Local widthReduction:Int = JInteger_S.valueOf(Self.jouter.widthReductionTextField_CanvasImageJPanel.getText())
                    Local heightReduction:Int = JInteger_S.valueOf(Self.jouter.heightReductionTextField_CanvasImageJPanel.getText())
                    If (((leftReduction <= 0) Or (topReduction <= 0)) Or (widthReduction <= 0)) Or (heightReduction <= 0) Then
                        canvasTrimUtil_l.process(Self.jouter.getImageProcessorInput(), -leftReduction, -topReduction, -widthReduction, -heightReduction, Self.jouter)
                    Else
                        canvasExpandUtil_l.process(Self.jouter.getImageProcessorInput(), leftReduction, topReduction, Self.jouter)
                    End If
                Catch e:Exception
                    logUtil_l.put(Self.jouter.commonStrings_CanvasImageJPanel_t.EXCEPTION, Self, Self.jouter.commonStrings_CanvasImageJPanel_t.RUN, e)
                End Try
            End Method
End Type

Type CanvasImageJPanel_j2 Extends JPanel
    Field jouter:CanvasImageJPanel

    Method jinit_CanvasImageJPanel_j2:CanvasImageJPanel_j2(jouter:CanvasImageJPanel)
        Self.jouter = jouter
        Self.jinit_JPanel()
        Return Self
    End Method


            Method paint(graphics_l:Graphics)
                If Self.jouter.result_CanvasImageJPanel <> Null Then
                    graphics_l.drawImage(Self.jouter.result_CanvasImageJPanel, 0, 0, Self.jouter.result_CanvasImageJPanel.getWidth(Null), Self.jouter.result_CanvasImageJPanel.getHeight(Null), Null)
                End If
            End Method
End Type

Type CanvasImageJPanel_j3 Extends ActionListener
    Field jouter:CanvasImageJPanel

    Method jinit_CanvasImageJPanel_j3:CanvasImageJPanel_j3(jouter:CanvasImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.writeOverOriginalJCheckBoxActionPerformed(evt)
            End Method
End Type

Type CanvasImageJPanel_j4 Extends ActionListener
    Field jouter:CanvasImageJPanel

    Method jinit_CanvasImageJPanel_j4:CanvasImageJPanel_j4(jouter:CanvasImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.generateJButtonActionPerformed(evt)
            End Method
End Type

Type CanvasImageJPanel_j5 Extends ActionListener
    Field jouter:CanvasImageJPanel

    Method jinit_CanvasImageJPanel_j5:CanvasImageJPanel_j5(jouter:CanvasImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.widthReductionTextFieldActionPerformed(evt)
            End Method
End Type

Type CanvasImageJPanel_j6 Extends ActionListener
    Field jouter:CanvasImageJPanel

    Method jinit_CanvasImageJPanel_j6:CanvasImageJPanel_j6(jouter:CanvasImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.widthReductionTextField1ActionPerformed(evt)
            End Method
End Type

