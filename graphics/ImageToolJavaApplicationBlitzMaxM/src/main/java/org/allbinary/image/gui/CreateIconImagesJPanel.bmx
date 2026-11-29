' Generated Code Do Not Modify
' package org.allbinary.image.gui
' juses JPanel ImageProcessorInputCompositeInterface LogUtil CommonStrings ImageProcessorInput JInteger Raster JSystem Exception Thread ImageUtil StringMaker File BasicArrayListD BasicArrayList BufferedImage ImagePersistanceUtil CanvasStrings AbFile JButton ActionListener ActionEvent GroupLayout JShort

Type CreateIconImagesJPanel Extends JPanel Implements ImageProcessorInputCompositeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_CreateIconImagesJPanel_t:CommonStrings
    Field imageProcessorInput_CreateIconImagesJPanel_t:ImageProcessorInput
    Field aboveJButton_CreateIconImagesJPanel:JButton

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CreateIconImagesJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_CreateIconImagesJPanel_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_CreateIconImagesJPanel:CreateIconImagesJPanel(imageProcessorInput_l:ImageProcessorInput)
        Self.jinit_JPanel()
        Self.jfields_CreateIconImagesJPanel()
        Self.initComponents()
        Self.imageProcessorInput_CreateIconImagesJPanel_t = imageProcessorInput_l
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
        Local araster:Raster = Self.imageProcessorInput_CreateIconImagesJPanel_t.getBufferedImageArray()[0].getAlphaRaster()
        If araster = Null Then
            JR.out_println("there is no Alpha channel!!!!!!!!!")
        Else
            JR.out_println("Alpha channel found !")
        End If
        Return Self
    End Method
    

    Method process()
        New CreateIconImagesJPanel_j1.jinit_CreateIconImagesJPanel_j1(Self).start()
    End Method
    

    Method getImageProcessorInput:ImageProcessorInput()
        Return Self.imageProcessorInput_CreateIconImagesJPanel_t
    End Method
    

    Method setImageProcessorInput(imageProcessorInput_l:ImageProcessorInput)
        Self.imageProcessorInput_CreateIconImagesJPanel_t = imageProcessorInput_l
    End Method
    

    Method initComponents()
        Self.aboveJButton_CreateIconImagesJPanel = New JButton.jinit_JButton()
        Self.aboveJButton_CreateIconImagesJPanel.setText("Process")
        Self.aboveJButton_CreateIconImagesJPanel.addActionListener(New CreateIconImagesJPanel_j2.jinit_CreateIconImagesJPanel_j2(Self))
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.aboveJButton_CreateIconImagesJPanel).addGap(0, 335, JShort_S.jc().MAX_VALUE)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(Self.aboveJButton_CreateIconImagesJPanel).addContainerGap(286, JShort_S.jc().MAX_VALUE)))
    End Method
    

    Method aboveJButtonActionPerformed(evt:ActionEvent)
        Self.process()
    End Method
End Type

Type CreateIconImagesJPanel_S
    Global jinst:CreateIconImagesJPanel_S

    Function jc:CreateIconImagesJPanel_S()
        If jinst = Null Then
            jinst = New CreateIconImagesJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type CreateIconImagesJPanel_j1 Extends Thread
    Field jouter:CreateIconImagesJPanel

    Method jinit_CreateIconImagesJPanel_j1:CreateIconImagesJPanel_j1(jouter:CreateIconImagesJPanel)
        Self.jouter = jouter
        Self.jinit_Thread()
        Return Self
    End Method


            Method run()
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                Try
                    Local imageUtil_l:ImageUtil = ImageUtil_S.getInstance()
                    Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
                    Local imageProcessorInput_l:ImageProcessorInput = Self.jouter.getImageProcessorInput()
                    Local files:File[] = imageProcessorInput_l.getFiles()
                    Local iconWidthList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
                    Local iconHeightList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
                    iconWidthList.add(864)
                    iconHeightList.add(864)
                    Local ANDROID:String = "android-icon-"
                    Local IOS:String = "ios-icon-"
                    Local size:Int = iconWidthList.size()
                    Local width:Int = 0
                    Local height:Int = 0
                    If 1 Then
                        Local index2:Int = 0
                        #jl2
                        While index2 < size
                        width = (JInteger(iconWidthList.get(index2))).intValue()
                        height = (JInteger(iconHeightList.get(index2))).intValue()
                        Local generatedBufferedImageArray:BufferedImage[] = imageUtil_l.createBufferedImage3(imageProcessorInput_l.getBufferedImageArray(), width, height, True)
                        Local imagePersistanceUtil_l:ImagePersistanceUtil = ImagePersistanceUtil_S.getInstance()
                        If 1 Then
                            Local index:Int = 0
                            #jl3
                            While index < generatedBufferedImageArray.Length
                            Local filePath:String = files[index].getAbsolutePath()
                            Local endIndex:Int = JR.lastIndexOf(filePath, Chr(92))
                            Local path:String = (filePath)[0..endIndex + 1]
                            stringMaker_l.delete_(0, stringMaker_l.length())
                            stringMaker_l.append(path).append(ANDROID).appendint(width).append(CanvasStrings_S.getInstance()._PNG)
                            Local newFilePath:String = stringMaker_l.toString()
                            imagePersistanceUtil_l.saveWithBatik(AbFile_S.createAbFile(newFilePath), generatedBufferedImageArray[index])
                            stringMaker_l.delete_(0, stringMaker_l.length())
                            stringMaker_l.append(path).append(IOS).appendint(width).append(CanvasStrings_S.getInstance()._PNG)
                            newFilePath = stringMaker_l.toString()
                            imagePersistanceUtil_l.saveWithBatik(AbFile_S.createAbFile(newFilePath), generatedBufferedImageArray[index])
                                index :+ 1
                            Wend
                        End If
                            index2 :+ 1
                        Wend
                    End If
                    Self.jouter.getParent().repaint()
                Catch e:Exception
                    logUtil_l.put(Self.jouter.commonStrings_CreateIconImagesJPanel_t.EXCEPTION, Self, Self.jouter.commonStrings_CreateIconImagesJPanel_t.RUN, e)
                End Try
            End Method
End Type

Type CreateIconImagesJPanel_j2 Extends ActionListener
    Field jouter:CreateIconImagesJPanel

    Method jinit_CreateIconImagesJPanel_j2:CreateIconImagesJPanel_j2(jouter:CreateIconImagesJPanel)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.aboveJButtonActionPerformed(evt)
            End Method
End Type

