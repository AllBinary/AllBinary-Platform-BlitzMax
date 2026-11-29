' Generated Code Do Not Modify
' package org.allbinary.image.gui
' juses JPanel ImageProcessorInputCompositeInterface LogUtil CommonStrings ImageStrings ImageProcessorInput BufferedImage Exception Thread JInteger ImageJ2SERotationUtil File StringMaker CommonSeps ImageIO RenderedImage Graphics JComboBox JLabel JButton JCheckBox JShort DefaultComboBoxModel CommonPhoneStrings ActionListener ActionEvent

Type RotationSpriteImageJPanel Extends JPanel Implements ImageProcessorInputCompositeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_RotationSpriteImageJPanel_t:CommonStrings
    Field imageStrings_RotationSpriteImageJPanel_t:ImageStrings
    Field imageProcessorInput_RotationSpriteImageJPanel_t:ImageProcessorInput
    Field result_RotationSpriteImageJPanel:BufferedImage
    Field generateJButton_RotationSpriteImageJPanel:JButton
    Field jLabel1_RotationSpriteImageJPanel:JLabel
    Field jLabel2_RotationSpriteImageJPanel:JLabel
    Field jLabel3_RotationSpriteImageJPanel:JLabel
    Field jPanel1_RotationSpriteImageJPanel:JPanel
    Field jPanel2_RotationSpriteImageJPanel:JPanel
    Field jPanel3_RotationSpriteImageJPanel:JPanel
    Field totalAngleJComboBox_RotationSpriteImageJPanel:JComboBox
    Field totalFramesJComboBox_RotationSpriteImageJPanel:JComboBox
    Field writeOverOriginalJCheckBox_RotationSpriteImageJPanel:JCheckBox

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RotationSpriteImageJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_RotationSpriteImageJPanel_t = CommonStrings_S.getInstance()
        Self.imageStrings_RotationSpriteImageJPanel_t = ImageStrings_S.getInstance()
    End Method
    

    Method jinit_RotationSpriteImageJPanel:RotationSpriteImageJPanel(imageProcessorInput_l:ImageProcessorInput)
        Self.jinit_JPanel()
        Self.jfields_RotationSpriteImageJPanel()
        Self.initComponents()
        Self.imageProcessorInput_RotationSpriteImageJPanel_t = imageProcessorInput_l
        Return Self
    End Method
    

    Method process()
        New RotationSpriteImageJPanel_j1.jinit_RotationSpriteImageJPanel_j1(Self).start()
    End Method
    

    Method initComponents()
        Self.jPanel1_RotationSpriteImageJPanel = New RotationSpriteImageJPanel_j2.jinit_RotationSpriteImageJPanel_j2(Self)
        Self.jPanel2_RotationSpriteImageJPanel = New JPanel.jinit_JPanel()
        Self.totalFramesJComboBox_RotationSpriteImageJPanel = New JComboBox.jinit_JComboBox()
        Self.jLabel1_RotationSpriteImageJPanel = New JLabel.jinit_JLabel()
        Self.generateJButton_RotationSpriteImageJPanel = New JButton.jinit_JButton()
        Self.totalAngleJComboBox_RotationSpriteImageJPanel = New JComboBox.jinit_JComboBox()
        Self.jLabel3_RotationSpriteImageJPanel = New JLabel.jinit_JLabel()
        Self.writeOverOriginalJCheckBox_RotationSpriteImageJPanel = New JCheckBox.jinit_JCheckBox()
        Self.jPanel3_RotationSpriteImageJPanel = New JPanel.jinit_JPanel()
        Self.jLabel2_RotationSpriteImageJPanel = New JLabel.jinit_JLabel()
        Local jPanel1Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel1_RotationSpriteImageJPanel)
        Self.jPanel1_RotationSpriteImageJPanel.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(0, 436, JShort_S.jc().MAX_VALUE))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(0, 227, JShort_S.jc().MAX_VALUE))
        Self.totalFramesJComboBox_RotationSpriteImageJPanel.setModel(New DefaultComboBoxModel.jinit_DefaultComboBoxModel([String(CommonPhoneStrings_S.getInstance().FOUR), String(CommonPhoneStrings_S.getInstance().NINE), String("18"), String("20"), String("36")]))
        Self.jLabel1_RotationSpriteImageJPanel.setText("Total Frames:")
        Self.generateJButton_RotationSpriteImageJPanel.setText("Generate")
        Self.generateJButton_RotationSpriteImageJPanel.addActionListener(New RotationSpriteImageJPanel_j3.jinit_RotationSpriteImageJPanel_j3(Self))
        Self.totalAngleJComboBox_RotationSpriteImageJPanel.setModel(New DefaultComboBoxModel.jinit_DefaultComboBoxModel([String("360"), String("90")]))
        Self.totalAngleJComboBox_RotationSpriteImageJPanel.addActionListener(New RotationSpriteImageJPanel_j4.jinit_RotationSpriteImageJPanel_j4(Self))
        Self.jLabel3_RotationSpriteImageJPanel.setText("Total Angle:")
        Self.writeOverOriginalJCheckBox_RotationSpriteImageJPanel.setText("Write Over Original")
        Local jPanel2Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel2_RotationSpriteImageJPanel)
        Self.jPanel2_RotationSpriteImageJPanel.setLayout(jPanel2Layout)
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(8, 8, 8).add(Self.jLabel1_RotationSpriteImageJPanel).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.totalFramesJComboBox_RotationSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.jLabel3_RotationSpriteImageJPanel).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.totalAngleJComboBox_RotationSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.writeOverOriginalJCheckBox_RotationSpriteImageJPanel).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.generateJButton_RotationSpriteImageJPanel).addContainerGap(org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.BASELINE).add(Self.jLabel1_RotationSpriteImageJPanel).add(Self.totalFramesJComboBox_RotationSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(Self.generateJButton_RotationSpriteImageJPanel).add(Self.totalAngleJComboBox_RotationSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(Self.jLabel3_RotationSpriteImageJPanel).add(Self.writeOverOriginalJCheckBox_RotationSpriteImageJPanel)))
        Self.jLabel2_RotationSpriteImageJPanel.setText("Results:")
        Local jPanel3Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel3_RotationSpriteImageJPanel)
        Self.jPanel3_RotationSpriteImageJPanel.setLayout(jPanel3Layout)
        jPanel3Layout.setHorizontalGroup(jPanel3Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(jPanel3Layout.createSequentialGroup().add(Self.jLabel2_RotationSpriteImageJPanel).addContainerGap(377, JShort_S.jc().MAX_VALUE)))
        jPanel3Layout.setVerticalGroup(jPanel3Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(Self.jLabel2_RotationSpriteImageJPanel))
        Local layout_l:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout_l)
        layout_l.setHorizontalGroup(layout_l.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(org_S.jc().jdesktop.layout.GroupLayout.TRAILING, Self.jPanel2_RotationSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).add(layout_l.createSequentialGroup().addContainerGap().add(Self.jPanel3_RotationSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addContainerGap()).add(Self.jPanel1_RotationSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE))
        layout_l.setVerticalGroup(layout_l.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(layout_l.createSequentialGroup().add(Self.jPanel2_RotationSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.UNRELATED).add(Self.jPanel3_RotationSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.jPanel1_RotationSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
    End Method
    

    Method generateJButtonActionPerformed(evt:ActionEvent)
        Self.process()
    End Method
    

    Method totalAngleJComboBoxActionPerformed(evt:ActionEvent)
    End Method
    

    Method getImageProcessorInput:ImageProcessorInput()
        Return Self.imageProcessorInput_RotationSpriteImageJPanel_t
    End Method
    

    Method setImageProcessorInput(imageProcessorInput_l:ImageProcessorInput)
        Self.imageProcessorInput_RotationSpriteImageJPanel_t = imageProcessorInput_l
    End Method
End Type

Type RotationSpriteImageJPanel_S
    Global jinst:RotationSpriteImageJPanel_S

    Function jc:RotationSpriteImageJPanel_S()
        If jinst = Null Then
            jinst = New RotationSpriteImageJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type RotationSpriteImageJPanel_j1 Extends Thread
    Field jouter:RotationSpriteImageJPanel

    Method jinit_RotationSpriteImageJPanel_j1:RotationSpriteImageJPanel_j1(jouter:RotationSpriteImageJPanel)
        Self.jouter = jouter
        Self.jinit_Thread()
        Return Self
    End Method


            Method run()
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                Try
                    Local generatedBufferedImageArray:BufferedImage[]
                    Local imageProcessorInput_l:ImageProcessorInput = Self.jouter.getImageProcessorInput()
                    Local bufferedImageArray:BufferedImage[] = imageProcessorInput_l.getBufferedImageArray()
                    If 1 Then
                        Local index:Int = 0
                        #jl1
                        While index < bufferedImageArray.Length
                        Local totalFrames:JInteger = JInteger_S.valueOf(String(Self.jouter.totalFramesJComboBox_RotationSpriteImageJPanel.getSelectedItem()))
                        Local totalAngle:JInteger = JInteger_S.valueOf(String(Self.jouter.totalAngleJComboBox_RotationSpriteImageJPanel.getSelectedItem()))
                        generatedBufferedImageArray = ImageJ2SERotationUtil_S.getInstance().getRotatedImages(bufferedImageArray[index], totalFrames, totalAngle)
                        Self.jouter.result_RotationSpriteImageJPanel = ImageJ2SERotationUtil_S.getInstance().createSpriteImage(generatedBufferedImageArray)
                        Self.jouter.getParent().repaint()
                        Local file_l:File = imageProcessorInput_l.getFiles()[index]
                        If (Not Self.jouter.writeOverOriginalJCheckBox_RotationSpriteImageJPanel.isSelected()) Then
                            Local filePath:String = file_l.getAbsolutePath()
                            Local extensionIndex:Int = JR.indexOf(filePath, Self.jouter.imageStrings_RotationSpriteImageJPanel_t.PNG_EXTENSION)
                            filePath = New StringMaker.jinit_StringMaker().append((filePath)[0..extensionIndex]).append(CommonSeps_S.getInstance().UNDERSCORE).append("sprite").append(Self.jouter.imageStrings_RotationSpriteImageJPanel_t.PNG_EXTENSION).toString()
                            logUtil_l.putF("New File Path: " + filePath, Self, Self.jouter.commonStrings_RotationSpriteImageJPanel_t.RUN)
                            file_l = New File.jinit_File(filePath)
                        End If
                        Local isWritten:Int = ImageIO_S.write(RenderedImage(Self.jouter.result_RotationSpriteImageJPanel), Self.jouter.imageStrings_RotationSpriteImageJPanel_t.PNG, file_l)
                        logUtil_l.putF((("File: " + JR.str(file_l)) + " Wrote: ") + JR.bstr(isWritten), Self, Self.jouter.commonStrings_RotationSpriteImageJPanel_t.RUN)
                            index :+ 1
                        Wend
                    End If
                Catch e:Exception
                    logUtil_l.put(Self.jouter.commonStrings_RotationSpriteImageJPanel_t.EXCEPTION, Self, Self.jouter.commonStrings_RotationSpriteImageJPanel_t.RUN, e)
                End Try
            End Method
End Type

Type RotationSpriteImageJPanel_j2 Extends JPanel
    Field jouter:RotationSpriteImageJPanel

    Method jinit_RotationSpriteImageJPanel_j2:RotationSpriteImageJPanel_j2(jouter:RotationSpriteImageJPanel)
        Self.jouter = jouter
        Self.jinit_JPanel()
        Return Self
    End Method


            Method paint(graphics_l:Graphics)
                If Self.jouter.result_RotationSpriteImageJPanel <> Null Then
                    graphics_l.drawImage(Self.jouter.result_RotationSpriteImageJPanel, 0, 0, Self.jouter.result_RotationSpriteImageJPanel.getWidth(Null), Self.jouter.result_RotationSpriteImageJPanel.getHeight(Null), Null)
                End If
            End Method
End Type

Type RotationSpriteImageJPanel_j3 Extends ActionListener
    Field jouter:RotationSpriteImageJPanel

    Method jinit_RotationSpriteImageJPanel_j3:RotationSpriteImageJPanel_j3(jouter:RotationSpriteImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.generateJButtonActionPerformed(evt)
            End Method
End Type

Type RotationSpriteImageJPanel_j4 Extends ActionListener
    Field jouter:RotationSpriteImageJPanel

    Method jinit_RotationSpriteImageJPanel_j4:RotationSpriteImageJPanel_j4(jouter:RotationSpriteImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.totalAngleJComboBoxActionPerformed(evt)
            End Method
End Type

