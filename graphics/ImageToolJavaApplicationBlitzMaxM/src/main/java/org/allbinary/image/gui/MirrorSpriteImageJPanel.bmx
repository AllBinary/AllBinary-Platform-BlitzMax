' Generated Code Do Not Modify
' package org.allbinary.image.gui
' juses JPanel ImageProcessorInputCompositeInterface LogUtil CommonStrings ImageStrings ImageProcessorInput BufferedImage Exception Thread MirrorImageUtil BufferedImageUtil2 File ImageIO RenderedImage JLayeredPane Graphics JCheckBox JButton JLabel JShort ActionListener ActionEvent

Type MirrorSpriteImageJPanel Extends JPanel Implements ImageProcessorInputCompositeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_MirrorSpriteImageJPanel_t:CommonStrings
    Field imageStrings_MirrorSpriteImageJPanel_t:ImageStrings
    Field imageProcessorInput_MirrorSpriteImageJPanel_t:ImageProcessorInput
    Field result_MirrorSpriteImageJPanel:BufferedImage
    Field generateJButton_MirrorSpriteImageJPanel:JButton
    Field horizontalJCheckBox_MirrorSpriteImageJPanel:JCheckBox
    Field imageHeightIsFrameSizeJCheckBox_MirrorSpriteImageJPanel:JCheckBox
    Field jLabel2_MirrorSpriteImageJPanel:JLabel
    Field jLayeredPane1_MirrorSpriteImageJPanel:JLayeredPane
    Field jPanel1_MirrorSpriteImageJPanel:JPanel
    Field jPanel2_MirrorSpriteImageJPanel:JPanel
    Field jPanel3_MirrorSpriteImageJPanel:JPanel
    Field verticleJCheckBox_MirrorSpriteImageJPanel:JCheckBox
    Field writeOverOriginalJCheckBox_MirrorSpriteImageJPanel:JCheckBox

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MirrorSpriteImageJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_MirrorSpriteImageJPanel_t = CommonStrings_S.getInstance()
        Self.imageStrings_MirrorSpriteImageJPanel_t = ImageStrings_S.getInstance()
    End Method
    

    Method jinit_MirrorSpriteImageJPanel:MirrorSpriteImageJPanel(imageProcessorInput_l:ImageProcessorInput)
        Self.jinit_JPanel()
        Self.jfields_MirrorSpriteImageJPanel()
        Self.logUtil_t.putF("Starting", Self, Self.commonStrings_MirrorSpriteImageJPanel_t.CONSTRUCTOR)
        Self.initComponents()
        Self.imageProcessorInput_MirrorSpriteImageJPanel_t = imageProcessorInput_l
        Return Self
    End Method
    

    Method process()
        New MirrorSpriteImageJPanel_j1.jinit_MirrorSpriteImageJPanel_j1(Self).start()
    End Method
    

    Method initComponents()
        Self.jLayeredPane1_MirrorSpriteImageJPanel = New JLayeredPane.jinit_JLayeredPane()
        Self.jPanel1_MirrorSpriteImageJPanel = New MirrorSpriteImageJPanel_j2.jinit_MirrorSpriteImageJPanel_j2(Self)
        Self.jPanel2_MirrorSpriteImageJPanel = New JPanel.jinit_JPanel()
        Self.imageHeightIsFrameSizeJCheckBox_MirrorSpriteImageJPanel = New JCheckBox.jinit_JCheckBox()
        Self.horizontalJCheckBox_MirrorSpriteImageJPanel = New JCheckBox.jinit_JCheckBox()
        Self.verticleJCheckBox_MirrorSpriteImageJPanel = New JCheckBox.jinit_JCheckBox()
        Self.writeOverOriginalJCheckBox_MirrorSpriteImageJPanel = New JCheckBox.jinit_JCheckBox()
        Self.generateJButton_MirrorSpriteImageJPanel = New JButton.jinit_JButton()
        Self.jPanel3_MirrorSpriteImageJPanel = New JPanel.jinit_JPanel()
        Self.jLabel2_MirrorSpriteImageJPanel = New JLabel.jinit_JLabel()
        Local jPanel1Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel1_MirrorSpriteImageJPanel)
        Self.jPanel1_MirrorSpriteImageJPanel.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(0, 507, JShort_S.jc().MAX_VALUE))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(0, 230, JShort_S.jc().MAX_VALUE))
        Self.imageHeightIsFrameSizeJCheckBox_MirrorSpriteImageJPanel.setSelected(True)
        Self.imageHeightIsFrameSizeJCheckBox_MirrorSpriteImageJPanel.setText("Image Height Is Frame Size")
        Self.imageHeightIsFrameSizeJCheckBox_MirrorSpriteImageJPanel.setEnabled(False)
        Self.imageHeightIsFrameSizeJCheckBox_MirrorSpriteImageJPanel.addActionListener(New MirrorSpriteImageJPanel_j3.jinit_MirrorSpriteImageJPanel_j3(Self))
        Self.horizontalJCheckBox_MirrorSpriteImageJPanel.setSelected(True)
        Self.horizontalJCheckBox_MirrorSpriteImageJPanel.setText("Horizontal")
        Self.horizontalJCheckBox_MirrorSpriteImageJPanel.setEnabled(False)
        Self.verticleJCheckBox_MirrorSpriteImageJPanel.setText("Verticle")
        Self.verticleJCheckBox_MirrorSpriteImageJPanel.setEnabled(False)
        Self.writeOverOriginalJCheckBox_MirrorSpriteImageJPanel.setText("Write Over Original")
        Self.generateJButton_MirrorSpriteImageJPanel.setText("Generate")
        Self.generateJButton_MirrorSpriteImageJPanel.addActionListener(New MirrorSpriteImageJPanel_j4.jinit_MirrorSpriteImageJPanel_j4(Self))
        Local jPanel2Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel2_MirrorSpriteImageJPanel)
        Self.jPanel2_MirrorSpriteImageJPanel.setLayout(jPanel2Layout)
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().addContainerGap(org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).add(Self.verticleJCheckBox_MirrorSpriteImageJPanel).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.UNRELATED).add(Self.horizontalJCheckBox_MirrorSpriteImageJPanel).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.imageHeightIsFrameSizeJCheckBox_MirrorSpriteImageJPanel).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.writeOverOriginalJCheckBox_MirrorSpriteImageJPanel).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.generateJButton_MirrorSpriteImageJPanel)))
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(jPanel2Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.BASELINE).add(Self.imageHeightIsFrameSizeJCheckBox_MirrorSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).add(Self.horizontalJCheckBox_MirrorSpriteImageJPanel).add(Self.verticleJCheckBox_MirrorSpriteImageJPanel).add(Self.writeOverOriginalJCheckBox_MirrorSpriteImageJPanel).add(Self.generateJButton_MirrorSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, 25, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE)).addContainerGap()))
        Self.jLabel2_MirrorSpriteImageJPanel.setText("Results:")
        Local jPanel3Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel3_MirrorSpriteImageJPanel)
        Self.jPanel3_MirrorSpriteImageJPanel.setLayout(jPanel3Layout)
        jPanel3Layout.setHorizontalGroup(jPanel3Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(jPanel3Layout.createSequentialGroup().add(Self.jLabel2_MirrorSpriteImageJPanel).addContainerGap(448, JShort_S.jc().MAX_VALUE)))
        jPanel3Layout.setVerticalGroup(jPanel3Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(Self.jLabel2_MirrorSpriteImageJPanel))
        Local layout_l:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout_l)
        layout_l.setHorizontalGroup(layout_l.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(org_S.jc().jdesktop.layout.GroupLayout.TRAILING, layout_l.createSequentialGroup().addContainerGap().add(Self.jPanel3_MirrorSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addContainerGap()).add(Self.jPanel1_MirrorSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).add(layout_l.createSequentialGroup().add(Self.jPanel2_MirrorSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap(org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
        layout_l.setVerticalGroup(layout_l.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(layout_l.createSequentialGroup().add(Self.jPanel2_MirrorSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, 25, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.jPanel3_MirrorSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.jPanel1_MirrorSpriteImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
    End Method
    

    Method generateJButtonActionPerformed(evt:ActionEvent)
        Self.process()
    End Method
    

    Method imageHeightIsFrameSizeJCheckBoxActionPerformed(evt:ActionEvent)
    End Method
    

    Method getImageProcessorInput:ImageProcessorInput()
        Return Self.imageProcessorInput_MirrorSpriteImageJPanel_t
    End Method
    

    Method setImageProcessorInput(imageProcessorInput_l:ImageProcessorInput)
        Self.imageProcessorInput_MirrorSpriteImageJPanel_t = imageProcessorInput_l
    End Method
End Type

Type MirrorSpriteImageJPanel_S
    Global jinst:MirrorSpriteImageJPanel_S

    Function jc:MirrorSpriteImageJPanel_S()
        If jinst = Null Then
            jinst = New MirrorSpriteImageJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type MirrorSpriteImageJPanel_j1 Extends Thread
    Field jouter:MirrorSpriteImageJPanel

    Method jinit_MirrorSpriteImageJPanel_j1:MirrorSpriteImageJPanel_j1(jouter:MirrorSpriteImageJPanel)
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
                        generatedBufferedImageArray = MirrorImageUtil_S.getInstance().getImages(bufferedImageArray[index], Self.jouter.verticleJCheckBox_MirrorSpriteImageJPanel.isSelected(), Self.jouter.horizontalJCheckBox_MirrorSpriteImageJPanel.isSelected())
                        Self.jouter.result_MirrorSpriteImageJPanel = BufferedImageUtil2_S.getInstance().createSpriteImage(generatedBufferedImageArray)
                        Self.jouter.getParent().repaint()
                        Local file_l:File = imageProcessorInput_l.getFiles()[index]
                        If (Not Self.jouter.writeOverOriginalJCheckBox_MirrorSpriteImageJPanel.isSelected()) Then
                            Local filePath:String = file_l.getAbsolutePath()
                            Local extensionIndex:Int = JR.indexOf(filePath, Self.jouter.imageStrings_MirrorSpriteImageJPanel_t.PNG_EXTENSION)
                            filePath = ((filePath)[0..extensionIndex] + "_mirror") + Self.jouter.imageStrings_MirrorSpriteImageJPanel_t.PNG_EXTENSION
                            logUtil_l.putF("Renamed File: " + filePath, Self, Self.jouter.commonStrings_MirrorSpriteImageJPanel_t.RUN)
                            file_l = New File.jinit_File(filePath)
                        End If
                        Local isWritten:Int = ImageIO_S.write(RenderedImage(Self.jouter.result_MirrorSpriteImageJPanel), Self.jouter.imageStrings_MirrorSpriteImageJPanel_t.PNG, file_l)
                        logUtil_l.putF((("File: " + JR.str(file_l)) + " Wrote: ") + JR.bstr(isWritten), Self, Self.jouter.commonStrings_MirrorSpriteImageJPanel_t.RUN)
                            index :+ 1
                        Wend
                    End If
                Catch e:Exception
                    logUtil_l.put(Self.jouter.commonStrings_MirrorSpriteImageJPanel_t.EXCEPTION, Self, Self.jouter.commonStrings_MirrorSpriteImageJPanel_t.RUN, e)
                End Try
            End Method
End Type

Type MirrorSpriteImageJPanel_j2 Extends JPanel
    Field jouter:MirrorSpriteImageJPanel

    Method jinit_MirrorSpriteImageJPanel_j2:MirrorSpriteImageJPanel_j2(jouter:MirrorSpriteImageJPanel)
        Self.jouter = jouter
        Self.jinit_JPanel()
        Return Self
    End Method


            Method paint(graphics_l:Graphics)
                If Self.jouter.result_MirrorSpriteImageJPanel <> Null Then
                    graphics_l.drawImage(Self.jouter.result_MirrorSpriteImageJPanel, 0, 0, Self.jouter.result_MirrorSpriteImageJPanel.getWidth(Null), Self.jouter.result_MirrorSpriteImageJPanel.getHeight(Null), Null)
                End If
            End Method
End Type

Type MirrorSpriteImageJPanel_j3 Extends ActionListener
    Field jouter:MirrorSpriteImageJPanel

    Method jinit_MirrorSpriteImageJPanel_j3:MirrorSpriteImageJPanel_j3(jouter:MirrorSpriteImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.imageHeightIsFrameSizeJCheckBoxActionPerformed(evt)
            End Method
End Type

Type MirrorSpriteImageJPanel_j4 Extends ActionListener
    Field jouter:MirrorSpriteImageJPanel

    Method jinit_MirrorSpriteImageJPanel_j4:MirrorSpriteImageJPanel_j4(jouter:MirrorSpriteImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.generateJButtonActionPerformed(evt)
            End Method
End Type

