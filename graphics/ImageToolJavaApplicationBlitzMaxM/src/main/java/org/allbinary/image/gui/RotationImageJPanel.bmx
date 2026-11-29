' Generated Code Do Not Modify
' package org.allbinary.image.gui
' juses JPanel ImageProcessedVisitor LogUtil CommonStrings ImageStrings ImageProcessorInput BufferedImage Exception Thread ImageArrayRotationUtil Graphics JLabel JButton JComboBox JCheckBox JShort ActionListener ActionEvent DefaultComboBoxModel File StringMaker CommonSeps ImageIO RenderedImage IOException

Type RotationImageJPanel Extends JPanel Implements ImageProcessedVisitor
    Field logUtil_t:LogUtil
    Field commonStrings_RotationImageJPanel_t:CommonStrings
    Field imageStrings_RotationImageJPanel_t:ImageStrings
    Field imageProcessorInput_RotationImageJPanel_t:ImageProcessorInput
    Field result_RotationImageJPanel:BufferedImage
    Field generateJButton_RotationImageJPanel:JButton
    Field jLabel1_RotationImageJPanel:JLabel
    Field jLabel2_RotationImageJPanel:JLabel
    Field jLabel3_RotationImageJPanel:JLabel
    Field jPanel1_RotationImageJPanel:JPanel
    Field jPanel2_RotationImageJPanel:JPanel
    Field jPanel3_RotationImageJPanel:JPanel
    Field totalAngleJComboBox_RotationImageJPanel:JComboBox
    Field writeOverOriginalJCheckBox_RotationImageJPanel:JCheckBox

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RotationImageJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_RotationImageJPanel_t = CommonStrings_S.getInstance()
        Self.imageStrings_RotationImageJPanel_t = ImageStrings_S.getInstance()
    End Method
    

    Method jinit_RotationImageJPanel:RotationImageJPanel(imageProcessorInput_l:ImageProcessorInput)
        Self.jinit_JPanel()
        Self.jfields_RotationImageJPanel()
        Self.initComponents()
        Self.imageProcessorInput_RotationImageJPanel_t = imageProcessorInput_l
        Return Self
    End Method
    

    Method process()
        New RotationImageJPanel_j1.jinit_RotationImageJPanel_j1(Self).start()
    End Method
    

    Method initComponents()
        Self.jPanel1_RotationImageJPanel = New RotationImageJPanel_j2.jinit_RotationImageJPanel_j2(Self)
        Self.jPanel2_RotationImageJPanel = New JPanel.jinit_JPanel()
        Self.jLabel1_RotationImageJPanel = New JLabel.jinit_JLabel()
        Self.generateJButton_RotationImageJPanel = New JButton.jinit_JButton()
        Self.totalAngleJComboBox_RotationImageJPanel = New JComboBox.jinit_JComboBox()
        Self.jLabel3_RotationImageJPanel = New JLabel.jinit_JLabel()
        Self.writeOverOriginalJCheckBox_RotationImageJPanel = New JCheckBox.jinit_JCheckBox()
        Self.jPanel3_RotationImageJPanel = New JPanel.jinit_JPanel()
        Self.jLabel2_RotationImageJPanel = New JLabel.jinit_JLabel()
        Local jPanel1Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel1_RotationImageJPanel)
        Self.jPanel1_RotationImageJPanel.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(0, 436, JShort_S.jc().MAX_VALUE))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(0, 227, JShort_S.jc().MAX_VALUE))
        Self.generateJButton_RotationImageJPanel.setText("Generate")
        Self.generateJButton_RotationImageJPanel.addActionListener(New RotationImageJPanel_j3.jinit_RotationImageJPanel_j3(Self))
        Self.totalAngleJComboBox_RotationImageJPanel.setModel(New DefaultComboBoxModel.jinit_DefaultComboBoxModel([String(Self.commonStrings_RotationImageJPanel_t.UP), String(Self.commonStrings_RotationImageJPanel_t.DOWN), String("-90"), String("90")]))
        Self.totalAngleJComboBox_RotationImageJPanel.addActionListener(New RotationImageJPanel_j4.jinit_RotationImageJPanel_j4(Self))
        Self.jLabel3_RotationImageJPanel.setText("Total Angle:")
        Self.writeOverOriginalJCheckBox_RotationImageJPanel.setText("Write Over Original")
        Local jPanel2Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel2_RotationImageJPanel)
        Self.jPanel2_RotationImageJPanel.setLayout(jPanel2Layout)
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(8, 8, 8).add(Self.jLabel1_RotationImageJPanel).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.jLabel3_RotationImageJPanel).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.totalAngleJComboBox_RotationImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.writeOverOriginalJCheckBox_RotationImageJPanel).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.generateJButton_RotationImageJPanel).addContainerGap(org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.BASELINE).add(Self.jLabel1_RotationImageJPanel).add(Self.generateJButton_RotationImageJPanel).add(Self.totalAngleJComboBox_RotationImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(Self.jLabel3_RotationImageJPanel).add(Self.writeOverOriginalJCheckBox_RotationImageJPanel)))
        Self.jLabel2_RotationImageJPanel.setText("Results:")
        Local jPanel3Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel3_RotationImageJPanel)
        Self.jPanel3_RotationImageJPanel.setLayout(jPanel3Layout)
        jPanel3Layout.setHorizontalGroup(jPanel3Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(jPanel3Layout.createSequentialGroup().add(Self.jLabel2_RotationImageJPanel).addContainerGap(377, JShort_S.jc().MAX_VALUE)))
        jPanel3Layout.setVerticalGroup(jPanel3Layout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(Self.jLabel2_RotationImageJPanel))
        Local layout_l:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout_l)
        layout_l.setHorizontalGroup(layout_l.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(org_S.jc().jdesktop.layout.GroupLayout.TRAILING, Self.jPanel2_RotationImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).add(layout_l.createSequentialGroup().addContainerGap().add(Self.jPanel3_RotationImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addContainerGap()).add(Self.jPanel1_RotationImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE))
        layout_l.setVerticalGroup(layout_l.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(layout_l.createSequentialGroup().add(Self.jPanel2_RotationImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.UNRELATED).add(Self.jPanel3_RotationImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(Self.jPanel1_RotationImageJPanel, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
    End Method
    

    Method generateJButtonActionPerformed(evt:ActionEvent)
        Self.process()
    End Method
    

    Method totalAngleJComboBoxActionPerformed(evt:ActionEvent)
    End Method
    

    Method getImageProcessorInput:ImageProcessorInput()
        Return Self.imageProcessorInput_RotationImageJPanel_t
    End Method
    

    Method setImageProcessorInput(imageProcessorInput_l:ImageProcessorInput)
        Self.imageProcessorInput_RotationImageJPanel_t = imageProcessorInput_l
    End Method
    

    Method visit(generatedBufferedImage:BufferedImage, name:String, index:Int)
        Self.result_RotationImageJPanel = generatedBufferedImage
        Self.getParent().repaint()
        Local file_l:File = Self.imageProcessorInput_RotationImageJPanel_t.getFiles()[index]
        If (Not Self.writeOverOriginalJCheckBox_RotationImageJPanel.isSelected()) Then
            Local filePath:String = file_l.getAbsolutePath()
            Local extensionIndex:Int = JR.indexOf(filePath, Self.imageStrings_RotationImageJPanel_t.PNG_EXTENSION)
            filePath = New StringMaker.jinit_StringMaker().append((filePath)[0..extensionIndex]).append(CommonSeps_S.getInstance().UNDERSCORE).append(name).append(Self.imageStrings_RotationImageJPanel_t.PNG_EXTENSION).toString()
            file_l = New File.jinit_File(filePath)
        End If
        Local isWritten:Int = ImageIO_S.write(RenderedImage(Self.result_RotationImageJPanel), Self.imageStrings_RotationImageJPanel_t.PNG, file_l)
        Self.logUtil_t.putF((("File: " + JR.str(file_l)) + " Wrote: ") + JR.bstr(isWritten), Self, Self.commonStrings_RotationImageJPanel_t.RUN)
    End Method
End Type

Type RotationImageJPanel_S
    Global jinst:RotationImageJPanel_S

    Function jc:RotationImageJPanel_S()
        If jinst = Null Then
            jinst = New RotationImageJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type RotationImageJPanel_j1 Extends Thread
    Field jouter:RotationImageJPanel

    Method jinit_RotationImageJPanel_j1:RotationImageJPanel_j1(jouter:RotationImageJPanel)
        Self.jouter = jouter
        Self.jinit_Thread()
        Return Self
    End Method


            Method run()
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                Try
                    Local angleAsString:String = String(Self.jouter.totalAngleJComboBox_RotationImageJPanel.getSelectedItem())
                    ImageArrayRotationUtil_S.getInstance().process(Self.jouter.getImageProcessorInput(), angleAsString, Self.jouter)
                Catch e:Exception
                    logUtil_l.put(Self.jouter.commonStrings_RotationImageJPanel_t.EXCEPTION, Self, Self.jouter.commonStrings_RotationImageJPanel_t.RUN, e)
                End Try
            End Method
End Type

Type RotationImageJPanel_j2 Extends JPanel
    Field jouter:RotationImageJPanel

    Method jinit_RotationImageJPanel_j2:RotationImageJPanel_j2(jouter:RotationImageJPanel)
        Self.jouter = jouter
        Self.jinit_JPanel()
        Return Self
    End Method


            Method paint(graphics_l:Graphics)
                If Self.jouter.result_RotationImageJPanel <> Null Then
                    graphics_l.drawImage(Self.jouter.result_RotationImageJPanel, 0, 0, Self.jouter.result_RotationImageJPanel.getWidth(Null), Self.jouter.result_RotationImageJPanel.getHeight(Null), Null)
                End If
            End Method
End Type

Type RotationImageJPanel_j3 Extends ActionListener
    Field jouter:RotationImageJPanel

    Method jinit_RotationImageJPanel_j3:RotationImageJPanel_j3(jouter:RotationImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.generateJButtonActionPerformed(evt)
            End Method
End Type

Type RotationImageJPanel_j4 Extends ActionListener
    Field jouter:RotationImageJPanel

    Method jinit_RotationImageJPanel_j4:RotationImageJPanel_j4(jouter:RotationImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.totalAngleJComboBoxActionPerformed(evt)
            End Method
End Type

