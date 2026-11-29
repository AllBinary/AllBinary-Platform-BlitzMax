' Generated Code Do Not Modify
' package org.allbinary.image.gui
' juses JPanel ImageProcessorInputCompositeInterface LogUtil CommonStrings ImageStrings ImageProcessorInput BufferedImage Exception Thread MirrorImageUtil File ImageIO RenderedImage JLayeredPane ButtonGroup Graphics JCheckBox JButton JRadioButton JLabel JShort ActionListener ActionEvent

Type MirrorImageJPanel Extends JPanel Implements ImageProcessorInputCompositeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_MirrorImageJPanel_t:CommonStrings
    Field imageStrings_MirrorImageJPanel_t:ImageStrings
    Field imageProcessorInput_MirrorImageJPanel_t:ImageProcessorInput
    Field result_MirrorImageJPanel:BufferedImage
    Field buttonGroup_MirrorImageJPanel_t:ButtonGroup
    Field generateJButton_MirrorImageJPanel:JButton
    Field horizontalJCheckBox_MirrorImageJPanel:JCheckBox
    Field jLabel2_MirrorImageJPanel:JLabel
    Field jLayeredPane1_MirrorImageJPanel:JLayeredPane
    Field jPanel1_MirrorImageJPanel:JPanel
    Field jPanel2_MirrorImageJPanel:JPanel
    Field jPanel3_MirrorImageJPanel:JPanel
    Field renameJRadioButton_MirrorImageJPanel:JRadioButton
    Field verticleJCheckBox_MirrorImageJPanel:JCheckBox
    Field writeOverOriginalJRadioButton_MirrorImageJPanel:JRadioButton

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MirrorImageJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_MirrorImageJPanel_t = CommonStrings_S.getInstance()
        Self.imageStrings_MirrorImageJPanel_t = ImageStrings_S.getInstance()
    End Method
    

    Method jinit_MirrorImageJPanel:MirrorImageJPanel(imageProcessorInput_l:ImageProcessorInput)
        Self.jinit_JPanel()
        Self.jfields_MirrorImageJPanel()
        Self.logUtil_t.putF("Starting", Self, Self.commonStrings_MirrorImageJPanel_t.CONSTRUCTOR)
        Self.initComponents()
        Self.imageProcessorInput_MirrorImageJPanel_t = imageProcessorInput_l
        Return Self
    End Method
    

    Method process()
        New MirrorImageJPanel_j1.jinit_MirrorImageJPanel_j1(Self).start()
    End Method
    

    Method initComponents()
        Self.jLayeredPane1_MirrorImageJPanel = New JLayeredPane.jinit_JLayeredPane()
        Self.buttonGroup_MirrorImageJPanel_t = New ButtonGroup.jinit_ButtonGroup()
        Self.jPanel1_MirrorImageJPanel = New MirrorImageJPanel_j2.jinit_MirrorImageJPanel_j2(Self)
        Self.jPanel2_MirrorImageJPanel = New JPanel.jinit_JPanel()
        Self.horizontalJCheckBox_MirrorImageJPanel = New JCheckBox.jinit_JCheckBox()
        Self.verticleJCheckBox_MirrorImageJPanel = New JCheckBox.jinit_JCheckBox()
        Self.generateJButton_MirrorImageJPanel = New JButton.jinit_JButton()
        Self.renameJRadioButton_MirrorImageJPanel = New JRadioButton.jinit_JRadioButton()
        Self.writeOverOriginalJRadioButton_MirrorImageJPanel = New JRadioButton.jinit_JRadioButton()
        Self.jPanel3_MirrorImageJPanel = New JPanel.jinit_JPanel()
        Self.jLabel2_MirrorImageJPanel = New JLabel.jinit_JLabel()
        Local jPanel1Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel1_MirrorImageJPanel)
        Self.jPanel1_MirrorImageJPanel.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(0, 522, JShort_S.jc().MAX_VALUE))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(0, 230, JShort_S.jc().MAX_VALUE))
        Self.horizontalJCheckBox_MirrorImageJPanel.setSelected(True)
        Self.horizontalJCheckBox_MirrorImageJPanel.setText("Horizontal")
        Self.horizontalJCheckBox_MirrorImageJPanel.setEnabled(False)
        Self.verticleJCheckBox_MirrorImageJPanel.setText("Verticle")
        Self.verticleJCheckBox_MirrorImageJPanel.setEnabled(False)
        Self.generateJButton_MirrorImageJPanel.setText("Generate")
        Self.generateJButton_MirrorImageJPanel.addActionListener(New MirrorImageJPanel_j3.jinit_MirrorImageJPanel_j3(Self))
        Self.renameJRadioButton_MirrorImageJPanel.setText("Save As filename_mirror")
        Self.renameJRadioButton_MirrorImageJPanel.addActionListener(New MirrorImageJPanel_j4.jinit_MirrorImageJPanel_j4(Self))
        Self.writeOverOriginalJRadioButton_MirrorImageJPanel.setText("Write Over Original")
        Local jPanel2Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel2_MirrorImageJPanel)
        Self.jPanel2_MirrorImageJPanel.setLayout(jPanel2Layout)
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().addContainerGap(org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).add(Self.verticleJCheckBox_MirrorImageJPanel).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.UNRELATED).add(Self.horizontalJCheckBox_MirrorImageJPanel).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.writeOverOriginalJRadioButton_MirrorImageJPanel).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.UNRELATED).add(Self.renameJRadioButton_MirrorImageJPanel).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.generateJButton_MirrorImageJPanel).add(37, 37, 37)))
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(jPanel2Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.BASELINE).add(Self.horizontalJCheckBox_MirrorImageJPanel).add(Self.verticleJCheckBox_MirrorImageJPanel).add(Self.writeOverOriginalJRadioButton_MirrorImageJPanel).add(Self.renameJRadioButton_MirrorImageJPanel).add(Self.generateJButton_MirrorImageJPanel)).addContainerGap()))
        Self.jLabel2_MirrorImageJPanel.setText("Results:")
        Local jPanel3Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel3_MirrorImageJPanel)
        Self.jPanel3_MirrorImageJPanel.setLayout(jPanel3Layout)
        jPanel3Layout.setHorizontalGroup(jPanel3Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(jPanel3Layout.createSequentialGroup().add(Self.jLabel2_MirrorImageJPanel).addContainerGap(433, JShort_S.jc().MAX_VALUE)))
        jPanel3Layout.setVerticalGroup(jPanel3Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(Self.jLabel2_MirrorImageJPanel))
        Local layout_l:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout_l)
        layout_l.setHorizontalGroup(layout_l.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(org_S.jc().jdesktop.layout.GroupLayout.TRAILING, layout_l.createSequentialGroup().addContainerGap().add(Self.jPanel3_MirrorImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addContainerGap()).add(Self.jPanel1_MirrorImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).add(layout_l.createSequentialGroup().add(Self.jPanel2_MirrorImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addContainerGap(org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
        layout_l.setVerticalGroup(layout_l.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(layout_l.createSequentialGroup().add(Self.jPanel2_MirrorImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, 25, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.jPanel3_MirrorImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.jPanel1_MirrorImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
    End Method
    

    Method generateJButtonActionPerformed(evt:ActionEvent)
        Self.process()
    End Method
    

    Method renameJRadioButtonActionPerformed(evt:ActionEvent)
    End Method
    

    Method getImageProcessorInput:ImageProcessorInput()
        Return Self.imageProcessorInput_MirrorImageJPanel_t
    End Method
    

    Method setImageProcessorInput(imageProcessorInput_l:ImageProcessorInput)
        Self.imageProcessorInput_MirrorImageJPanel_t = imageProcessorInput_l
    End Method
End Type

Type MirrorImageJPanel_S
    Global jinst:MirrorImageJPanel_S

    Function jc:MirrorImageJPanel_S()
        If jinst = Null Then
            jinst = New MirrorImageJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type MirrorImageJPanel_j1 Extends Thread
    Field jouter:MirrorImageJPanel

    Method jinit_MirrorImageJPanel_j1:MirrorImageJPanel_j1(jouter:MirrorImageJPanel)
        Self.jouter = jouter
        Self.jinit_Thread()
        Return Self
    End Method


            Method run()
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                Try
                    Local imageProcessorInput_l:ImageProcessorInput = Self.jouter.getImageProcessorInput()
                    Local bufferedImageArray:BufferedImage[] = imageProcessorInput_l.getBufferedImageArray()
                    If 1 Then
                        Local index:Int = 0
                        #jl1
                        While index < bufferedImageArray.Length
                        Self.jouter.result_MirrorImageJPanel = MirrorImageUtil_S.getInstance().getImage(bufferedImageArray[index], Self.jouter.verticleJCheckBox_MirrorImageJPanel.isSelected(), Self.jouter.horizontalJCheckBox_MirrorImageJPanel.isSelected())
                        Local file_l:File = imageProcessorInput_l.getFiles()[index]
                        If Self.jouter.writeOverOriginalJRadioButton_MirrorImageJPanel.isSelected() Then
                        ElseIf Self.jouter.renameJRadioButton_MirrorImageJPanel.isSelected() Then
                            Local filePath:String = file_l.getAbsolutePath()
                            Local extensionIndex:Int = JR.indexOf(filePath, Self.jouter.imageStrings_MirrorImageJPanel_t.PNG_EXTENSION)
                            filePath = ((filePath)[0..extensionIndex] + "_mirror") + Self.jouter.imageStrings_MirrorImageJPanel_t.PNG_EXTENSION
                            logUtil_l.putF("Renamed File: " + filePath, Self, Self.jouter.commonStrings_MirrorImageJPanel_t.RUN)
                            file_l = New File.jinit_File(filePath)
                        End If
                        Local isWritten:Int = ImageIO_S.write(RenderedImage(Self.jouter.result_MirrorImageJPanel), Self.jouter.imageStrings_MirrorImageJPanel_t.PNG, file_l)
                        logUtil_l.putF((("File: " + JR.str(file_l)) + " Wrote: ") + JR.bstr(isWritten), Self, Self.jouter.commonStrings_MirrorImageJPanel_t.RUN)
                        Self.jouter.getParent().repaint()
                            index :+ 1
                        Wend
                    End If
                Catch e:Exception
                    logUtil_l.put(Self.jouter.commonStrings_MirrorImageJPanel_t.EXCEPTION, Self, Self.jouter.commonStrings_MirrorImageJPanel_t.RUN, e)
                End Try
            End Method
End Type

Type MirrorImageJPanel_j2 Extends JPanel
    Field jouter:MirrorImageJPanel

    Method jinit_MirrorImageJPanel_j2:MirrorImageJPanel_j2(jouter:MirrorImageJPanel)
        Self.jouter = jouter
        Self.jinit_JPanel()
        Return Self
    End Method


            Method paint(graphics_l:Graphics)
                If Self.jouter.result_MirrorImageJPanel <> Null Then
                    graphics_l.drawImage(Self.jouter.result_MirrorImageJPanel, 0, 0, Self.jouter.result_MirrorImageJPanel.getWidth(Null), Self.jouter.result_MirrorImageJPanel.getHeight(Null), Null)
                End If
            End Method
End Type

Type MirrorImageJPanel_j3 Extends ActionListener
    Field jouter:MirrorImageJPanel

    Method jinit_MirrorImageJPanel_j3:MirrorImageJPanel_j3(jouter:MirrorImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.generateJButtonActionPerformed(evt)
            End Method
End Type

Type MirrorImageJPanel_j4 Extends ActionListener
    Field jouter:MirrorImageJPanel

    Method jinit_MirrorImageJPanel_j4:MirrorImageJPanel_j4(jouter:MirrorImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.renameJRadioButtonActionPerformed(evt)
            End Method
End Type

