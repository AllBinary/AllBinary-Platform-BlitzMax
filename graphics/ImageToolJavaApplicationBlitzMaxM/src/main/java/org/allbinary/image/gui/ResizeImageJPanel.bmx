' Generated Code Do Not Modify
' package org.allbinary.image.gui
' juses JPanel ImageProcessorInputCompositeInterface LogUtil CommonStrings ImageProcessorInput JInteger DefaultComboBoxModel Raster JSystem Exception Thread ImageUtil JFloat File BufferedImage ImagePersistanceUtil FileWrapperUtil JLabel JComboBox JButton JTextField ActionListener ActionEvent Dimension GroupLayout LayoutStyle JShort

Type ResizeImageJPanel Extends JPanel Implements ImageProcessorInputCompositeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_ResizeImageJPanel_t:CommonStrings
    Field imageProcessorInput_ResizeImageJPanel_t:ImageProcessorInput
    Field aboveJButton_ResizeImageJPanel:JButton
    Field adjustFor16AboveJButton_ResizeImageJPanel:JButton
    Field adjustFor16BelowJButton_ResizeImageJPanel:JButton
    Field floatPercentJTextField_ResizeImageJPanel:JTextField
    Field jComboBox1_ResizeImageJPanel:JComboBox
    Field jLabel1_ResizeImageJPanel:JLabel
    Field jLabel2_ResizeImageJPanel:JLabel
    Field jLabel3_ResizeImageJPanel:JLabel
    Field jTextField1_ResizeImageJPanel:JTextField
    Field jTextField2_ResizeImageJPanel:JTextField
    Field updateJButton_ResizeImageJPanel:JButton

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ResizeImageJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ResizeImageJPanel_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_ResizeImageJPanel:ResizeImageJPanel(imageProcessorInput_l:ImageProcessorInput)
        Self.jinit_JPanel()
        Self.jfields_ResizeImageJPanel()
        Self.initComponents()
        Self.imageProcessorInput_ResizeImageJPanel_t = imageProcessorInput_l
        Local numberStringArray:String[] = New String[101]
        numberStringArray[0] = JInteger_S.toString(-1)
        If 1 Then
            Local index:Int = 1
            #jl1
            While index < 100
            numberStringArray[index] = JInteger_S.toString(index)
                index :+ 1
            Wend
        End If
        Self.jComboBox1_ResizeImageJPanel.setModel(New DefaultComboBoxModel.jinit_DefaultComboBoxModel(numberStringArray))
        Local araster:Raster = Self.imageProcessorInput_ResizeImageJPanel_t.getBufferedImageArray()[0].getAlphaRaster()
        If araster = Null Then
            JR.out_println("there is no Alpha channel!!!!!!!!!")
        Else
            JR.out_println("Alpha channel found !")
        End If
        Return Self
    End Method
    

    Method process()
        New ResizeImageJPanel_j1.jinit_ResizeImageJPanel_j1(Self).start()
    End Method
    

    Method update()
        New ResizeImageJPanel_j2.jinit_ResizeImageJPanel_j2(Self).start()
    End Method
    

    Method updateFor16Above()
        New ResizeImageJPanel_j3.jinit_ResizeImageJPanel_j3(Self).start()
    End Method
    

    Method updateFor16Below()
        New ResizeImageJPanel_j4.jinit_ResizeImageJPanel_j4(Self).start()
    End Method
    

    Method getImageProcessorInput:ImageProcessorInput()
        Return Self.imageProcessorInput_ResizeImageJPanel_t
    End Method
    

    Method setImageProcessorInput(imageProcessorInput_l:ImageProcessorInput)
        Self.imageProcessorInput_ResizeImageJPanel_t = imageProcessorInput_l
    End Method
    

    Method initComponents()
        Self.jLabel1_ResizeImageJPanel = New JLabel.jinit_JLabel()
        Self.jComboBox1_ResizeImageJPanel = New JComboBox.jinit_JComboBox()
        Self.aboveJButton_ResizeImageJPanel = New JButton.jinit_JButton()
        Self.jTextField1_ResizeImageJPanel = New JTextField.jinit_JTextField()
        Self.jLabel2_ResizeImageJPanel = New JLabel.jinit_JLabel()
        Self.jLabel3_ResizeImageJPanel = New JLabel.jinit_JLabel()
        Self.jTextField2_ResizeImageJPanel = New JTextField.jinit_JTextField()
        Self.updateJButton_ResizeImageJPanel = New JButton.jinit_JButton()
        Self.floatPercentJTextField_ResizeImageJPanel = New JTextField.jinit_JTextField()
        Self.adjustFor16AboveJButton_ResizeImageJPanel = New JButton.jinit_JButton()
        Self.adjustFor16BelowJButton_ResizeImageJPanel = New JButton.jinit_JButton()
        Self.jLabel1_ResizeImageJPanel.setText("Percent:")
        Self.jComboBox1_ResizeImageJPanel.setModel(New DefaultComboBoxModel.jinit_DefaultComboBoxModel([String("Item 1"), String("Item 2"), String("Item 3"), String("Item 4")]))
        Self.aboveJButton_ResizeImageJPanel.setText("Process")
        Self.aboveJButton_ResizeImageJPanel.addActionListener(New ResizeImageJPanel_j5.jinit_ResizeImageJPanel_j5(Self))
        Self.jLabel2_ResizeImageJPanel.setText("Width:")
        Self.jLabel3_ResizeImageJPanel.setText("Height:")
        Self.updateJButton_ResizeImageJPanel.setText("Update")
        Self.updateJButton_ResizeImageJPanel.addActionListener(New ResizeImageJPanel_j6.jinit_ResizeImageJPanel_j6(Self))
        Self.floatPercentJTextField_ResizeImageJPanel.setText("-1.000000")
        Self.floatPercentJTextField_ResizeImageJPanel.setMinimumSize(New Dimension.jinit_Dimension(120, 22))
        Self.adjustFor16AboveJButton_ResizeImageJPanel.setText("Adjust for 16 Above")
        Self.adjustFor16AboveJButton_ResizeImageJPanel.addActionListener(New ResizeImageJPanel_j7.jinit_ResizeImageJPanel_j7(Self))
        Self.adjustFor16BelowJButton_ResizeImageJPanel.setText("Adjust for 16 Below")
        Self.adjustFor16BelowJButton_ResizeImageJPanel.addActionListener(New ResizeImageJPanel_j8.jinit_ResizeImageJPanel_j8(Self))
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.jLabel1_ResizeImageJPanel).addComponent(Self.jLabel2_ResizeImageJPanel).addComponent(Self.jLabel3_ResizeImageJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING, False).addComponent(Self.jComboBox1_ResizeImageJPanel, 0, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).addComponent(Self.jTextField1_ResizeImageJPanel).addComponent(Self.jTextField2_ResizeImageJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.UNRELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.floatPercentJTextField_ResizeImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.adjustFor16AboveJButton_ResizeImageJPanel).addComponent(Self.adjustFor16BelowJButton_ResizeImageJPanel)).addContainerGap(GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)).addGroup(layout.createSequentialGroup().addComponent(Self.updateJButton_ResizeImageJPanel).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.aboveJButton_ResizeImageJPanel).addGap(0, 250, JShort_S.jc().MAX_VALUE)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel1_ResizeImageJPanel).addComponent(Self.jComboBox1_ResizeImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.floatPercentJTextField_ResizeImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jTextField1_ResizeImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.jLabel2_ResizeImageJPanel).addComponent(Self.adjustFor16AboveJButton_ResizeImageJPanel)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.jLabel3_ResizeImageJPanel).addComponent(Self.jTextField2_ResizeImageJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.adjustFor16BelowJButton_ResizeImageJPanel)).addGap(18, 18, 18).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.aboveJButton_ResizeImageJPanel).addComponent(Self.updateJButton_ResizeImageJPanel)).addContainerGap(175, JShort_S.jc().MAX_VALUE)))
    End Method
    

    Method aboveJButtonActionPerformed(evt:ActionEvent)
        Self.process()
    End Method
    

    Method updateJButtonActionPerformed(evt:ActionEvent)
        Self.update()
    End Method
    

    Method adjustFor16AboveJButtonActionPerformed(evt:ActionEvent)
        Self.updateFor16Above()
    End Method
    

    Method adjustFor16BelowJButtonActionPerformed(evt:ActionEvent)
        Self.updateFor16Below()
    End Method
End Type

Type ResizeImageJPanel_S
    Global jinst:ResizeImageJPanel_S

    Function jc:ResizeImageJPanel_S()
        If jinst = Null Then
            jinst = New ResizeImageJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type ResizeImageJPanel_j1 Extends Thread
    Field jouter:ResizeImageJPanel

    Method jinit_ResizeImageJPanel_j1:ResizeImageJPanel_j1(jouter:ResizeImageJPanel)
        Self.jouter = jouter
        Self.jinit_Thread()
        Return Self
    End Method


            Method run()
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                Try
                    Local imageUtil_l:ImageUtil = ImageUtil_S.getInstance()
                    Local percent:JInteger = JInteger_S.valueOf(String(Self.jouter.jComboBox1_ResizeImageJPanel.getSelectedItem()))
                    Local percentAsFloat:JFloat = JFloat_S.parseFloat(Self.jouter.floatPercentJTextField_ResizeImageJPanel.getText())
                    Local imageProcessorInput_l:ImageProcessorInput = Self.jouter.getImageProcessorInput()
                    Local files:File[] = imageProcessorInput_l.getFiles()
                    Local generatedBufferedImageArray:BufferedImage[] = Null
                    If percentAsFloat.intValue() <> -1 Then
                        generatedBufferedImageArray = imageUtil_l.createBufferedImage2(imageProcessorInput_l.getBufferedImageArray(), percentAsFloat, True)
                    ElseIf percent.intValue() <> -1 Then
                        generatedBufferedImageArray = imageUtil_l.createBufferedImageForResize(imageProcessorInput_l.getBufferedImageArray(), percent, True)
                    Else
                        Local width:JInteger = JInteger_S.valueOf(String(Self.jouter.jTextField1_ResizeImageJPanel.getText()))
                        Local height:JInteger = JInteger_S.valueOf(String(Self.jouter.jTextField2_ResizeImageJPanel.getText()))
                        generatedBufferedImageArray = imageUtil_l.createBufferedImage3(imageProcessorInput_l.getBufferedImageArray(), width, height, True)
                    End If
                    Local araster:Raster = generatedBufferedImageArray[0].getAlphaRaster()
                    If araster = Null Then
                        JR.out_println("No Alpha Channel In Result")
                    Else
                        JR.out_println("Found Alpha Channel In Result")
                    End If
                    Local imagePersistanceUtil_l:ImagePersistanceUtil = ImagePersistanceUtil_S.getInstance()
                    If 1 Then
                        Local index:Int = 0
                        #jl2
                        While index < generatedBufferedImageArray.Length
                        imagePersistanceUtil_l.saveWithBatik(FileWrapperUtil_S.wrapFile(files[index]), generatedBufferedImageArray[index])
                            index :+ 1
                        Wend
                    End If
                    Self.jouter.getParent().repaint()
                Catch e:Exception
                    logUtil_l.put(Self.jouter.commonStrings_ResizeImageJPanel_t.EXCEPTION, Self, Self.jouter.commonStrings_ResizeImageJPanel_t.RUN, e)
                End Try
            End Method
End Type

Type ResizeImageJPanel_j2 Extends Thread
    Field jouter:ResizeImageJPanel

    Method jinit_ResizeImageJPanel_j2:ResizeImageJPanel_j2(jouter:ResizeImageJPanel)
        Self.jouter = jouter
        Self.jinit_Thread()
        Return Self
    End Method


            Method run()
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                Try
                    Local imageProcessorInput_l:ImageProcessorInput = Self.jouter.getImageProcessorInput()
                    Local size:Int = imageProcessorInput_l.getBufferedImageArray().Length
                    Local bufferedImageArray:BufferedImage[] = imageProcessorInput_l.getBufferedImageArray()
                    Local bufferedImage_l:BufferedImage
                    If 1 Then
                        Local index:Int = 0
                        #jl3
                        While index < size
                        bufferedImage_l = bufferedImageArray[0]
                        Self.jouter.jTextField1_ResizeImageJPanel.setText(JInteger_S.toString(bufferedImage_l.getWidth()))
                        Self.jouter.jTextField2_ResizeImageJPanel.setText(JInteger_S.toString(bufferedImage_l.getHeight()))
                            index :+ 1
                        Wend
                    End If
                    Self.jouter.getParent().repaint()
                Catch e:Exception
                    logUtil_l.put(Self.jouter.commonStrings_ResizeImageJPanel_t.EXCEPTION, Self, Self.jouter.commonStrings_ResizeImageJPanel_t.RUN, e)
                End Try
            End Method
End Type

Type ResizeImageJPanel_j3 Extends Thread
    Field jouter:ResizeImageJPanel

    Method jinit_ResizeImageJPanel_j3:ResizeImageJPanel_j3(jouter:ResizeImageJPanel)
        Self.jouter = jouter
        Self.jinit_Thread()
        Return Self
    End Method


            Method run()
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                Try
                    Local imageProcessorInput_l:ImageProcessorInput = Self.jouter.getImageProcessorInput()
                    Local size:Int = imageProcessorInput_l.getBufferedImageArray().Length
                    Local bufferedImageArray:BufferedImage[] = imageProcessorInput_l.getBufferedImageArray()
                    Local bufferedImage_l:BufferedImage
                    If 1 Then
                        Local index:Int = 0
                        #jl4
                        While index < size
                        bufferedImage_l = bufferedImageArray[0]
                        Self.jouter.jTextField1_ResizeImageJPanel.setText(JInteger_S.toString((bufferedImage_l.getWidth() / 16) * 16))
                        Self.jouter.jTextField2_ResizeImageJPanel.setText(JInteger_S.toString((bufferedImage_l.getHeight() / 16) * 16))
                            index :+ 1
                        Wend
                    End If
                    Self.jouter.getParent().repaint()
                Catch e:Exception
                    logUtil_l.put(Self.jouter.commonStrings_ResizeImageJPanel_t.EXCEPTION, Self, Self.jouter.commonStrings_ResizeImageJPanel_t.RUN, e)
                End Try
            End Method
End Type

Type ResizeImageJPanel_j4 Extends Thread
    Field jouter:ResizeImageJPanel

    Method jinit_ResizeImageJPanel_j4:ResizeImageJPanel_j4(jouter:ResizeImageJPanel)
        Self.jouter = jouter
        Self.jinit_Thread()
        Return Self
    End Method


            Method run()
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                Try
                    Local imageProcessorInput_l:ImageProcessorInput = Self.jouter.getImageProcessorInput()
                    Local size:Int = imageProcessorInput_l.getBufferedImageArray().Length
                    Local bufferedImageArray:BufferedImage[] = imageProcessorInput_l.getBufferedImageArray()
                    Local bufferedImage_l:BufferedImage
                    If 1 Then
                        Local index:Int = 0
                        #jl5
                        While index < size
                        bufferedImage_l = bufferedImageArray[0]
                        Self.jouter.jTextField1_ResizeImageJPanel.setText(JInteger_S.toString(((bufferedImage_l.getWidth() / 16) + 1) * 16))
                        Self.jouter.jTextField2_ResizeImageJPanel.setText(JInteger_S.toString(((bufferedImage_l.getHeight() / 16) + 1) * 16))
                            index :+ 1
                        Wend
                    End If
                    Self.jouter.getParent().repaint()
                Catch e:Exception
                    logUtil_l.put(Self.jouter.commonStrings_ResizeImageJPanel_t.EXCEPTION, Self, Self.jouter.commonStrings_ResizeImageJPanel_t.RUN, e)
                End Try
            End Method
End Type

Type ResizeImageJPanel_j5 Extends ActionListener
    Field jouter:ResizeImageJPanel

    Method jinit_ResizeImageJPanel_j5:ResizeImageJPanel_j5(jouter:ResizeImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.aboveJButtonActionPerformed(evt)
            End Method
End Type

Type ResizeImageJPanel_j6 Extends ActionListener
    Field jouter:ResizeImageJPanel

    Method jinit_ResizeImageJPanel_j6:ResizeImageJPanel_j6(jouter:ResizeImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.updateJButtonActionPerformed(evt)
            End Method
End Type

Type ResizeImageJPanel_j7 Extends ActionListener
    Field jouter:ResizeImageJPanel

    Method jinit_ResizeImageJPanel_j7:ResizeImageJPanel_j7(jouter:ResizeImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.adjustFor16AboveJButtonActionPerformed(evt)
            End Method
End Type

Type ResizeImageJPanel_j8 Extends ActionListener
    Field jouter:ResizeImageJPanel

    Method jinit_ResizeImageJPanel_j8:ResizeImageJPanel_j8(jouter:ResizeImageJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.adjustFor16BelowJButtonActionPerformed(evt)
            End Method
End Type

