' Generated Code Do Not Modify
' package org.allbinary.image.gui
' juses JFrame FileJDialogListenerInterface LogUtil CommonStrings ImageProcessorInputCompositeInterface FileJDialog ImageProcessorInput CommonPhoneStrings Exception JDialog JLabel JTextField JButton JPanel JMenuBar JMenu JMenuItem Dimension ActionListener ActionEvent JShort WindowConstants GridLayout ImageUnifierJPanel ImageAnalysis ImageAnalysisResults ImageAnalysisResultsJPanel Arrays Comparator File JInteger BufferedImage ImageIO RotationSpriteImageJPanel SpriteSplitterImageJPanel RotationImageJPanel ResizeImageJPanel CreateIconImagesJPanel CanvasImageJPanel MirrorSpriteImageJPanel MirrorImageJPanel ColorRange ColorRangeInterface

Type ImageToolJFrame Extends JFrame Implements FileJDialogListenerInterface
    Field logUtil_t:LogUtil
    Field commonStrings_ImageToolJFrame_t:CommonStrings
    Field fileJDialog_ImageToolJFrame_t:FileJDialog
    Field imageProcessorInput_ImageToolJFrame_t:ImageProcessorInput
    Field analysisActionJDialog_ImageToolJFrame:JDialog
    Field analyzeJMenuItem_ImageToolJFrame:JMenuItem
    Field blueJLabel_ImageToolJFrame:JLabel
    Field colorRangeJLabel_ImageToolJFrame:JLabel
    Field createStripImageJMenuItem_ImageToolJFrame:JMenuItem
    Field fileJMenu_ImageToolJFrame:JMenu
    Field generateSpriteSplitterMenuItem_ImageToolJFrame:JMenuItem
    Field generateRotationMenuItem_ImageToolJFrame:JMenuItem
    Field generateMirrorSpriteMenuItem_ImageToolJFrame:JMenuItem
    Field generateRotationSpriteJMenuItem_ImageToolJFrame:JMenuItem
    Field greenJLabel_ImageToolJFrame:JLabel
    Field jPanel1_ImageToolJFrame:JPanel
    Field mainJMenuBar_ImageToolJFrame:JMenuBar
    Field maxBlueJTextField_ImageToolJFrame:JTextField
    Field maxGreenJTextField_ImageToolJFrame:JTextField
    Field maxJLabel_ImageToolJFrame:JLabel
    Field maxRedJTextField_ImageToolJFrame:JTextField
    Field minBlueJTextField_ImageToolJFrame:JTextField
    Field minGreenJTextField_ImageToolJFrame:JTextField
    Field minJLabel_ImageToolJFrame:JLabel
    Field minRedJTextField_ImageToolJFrame:JTextField
    Field mirrorJMenuItem_ImageToolJFrame:JMenuItem
    Field okJButton_ImageToolJFrame:JButton
    Field openImageJMenuItem_ImageToolJFrame:JMenuItem
    Field processingJMenu_ImageToolJFrame:JMenu
    Field redJLabel_ImageToolJFrame:JLabel
    Field scaleImagesJMenuItem_ImageToolJFrame:JMenuItem
    Field canvasImagesJMenuItem_ImageToolJFrame:JMenuItem
    Field createIconImagesJMenuItem_ImageToolJFrame:JMenuItem
    Field titleJLabel_ImageToolJFrame:JLabel

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageToolJFrame()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ImageToolJFrame_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_ImageToolJFrame:ImageToolJFrame()
        Self.jinit_JFrame()
        Self.jfields_ImageToolJFrame()
        Self.initComponents()
        Local commonPhoneStrings_l:CommonPhoneStrings = CommonPhoneStrings_S.getInstance()
        Self.setSize(640, 480)
        Self.getMaxRedJTextField().setText("255")
        Self.getMaxGreenJTextField().setText("255")
        Self.getMaxBlueJTextField().setText("255")
        Self.getMinRedJTextField().setText(commonPhoneStrings_l.ZERO)
        Self.getMinGreenJTextField().setText(commonPhoneStrings_l.ZERO)
        Self.getMinBlueJTextField().setText(commonPhoneStrings_l.ZERO)
        Self.fileJDialog_ImageToolJFrame_t = New FileJDialog.jinit_FileJDialog()
        Self.fileJDialog_ImageToolJFrame_t.addFinishedListener(Self)
        Return Self
    End Method
    

    Method initComponents()
        Self.analysisActionJDialog_ImageToolJFrame = New JDialog.jinit_JDialog()
        Self.titleJLabel_ImageToolJFrame = New JLabel.jinit_JLabel()
        Self.colorRangeJLabel_ImageToolJFrame = New JLabel.jinit_JLabel()
        Self.redJLabel_ImageToolJFrame = New JLabel.jinit_JLabel()
        Self.minJLabel_ImageToolJFrame = New JLabel.jinit_JLabel()
        Self.maxJLabel_ImageToolJFrame = New JLabel.jinit_JLabel()
        Self.greenJLabel_ImageToolJFrame = New JLabel.jinit_JLabel()
        Self.blueJLabel_ImageToolJFrame = New JLabel.jinit_JLabel()
        Self.minRedJTextField_ImageToolJFrame = New JTextField.jinit_JTextField()
        Self.maxRedJTextField_ImageToolJFrame = New JTextField.jinit_JTextField()
        Self.maxGreenJTextField_ImageToolJFrame = New JTextField.jinit_JTextField()
        Self.minBlueJTextField_ImageToolJFrame = New JTextField.jinit_JTextField()
        Self.maxBlueJTextField_ImageToolJFrame = New JTextField.jinit_JTextField()
        Self.okJButton_ImageToolJFrame = New JButton.jinit_JButton()
        Self.minGreenJTextField_ImageToolJFrame = New JTextField.jinit_JTextField()
        Self.jPanel1_ImageToolJFrame = New JPanel.jinit_JPanel()
        Self.mainJMenuBar_ImageToolJFrame = New JMenuBar.jinit_JMenuBar()
        Self.fileJMenu_ImageToolJFrame = New JMenu.jinit_JMenu()
        Self.openImageJMenuItem_ImageToolJFrame = New JMenuItem.jinit_JMenuItem()
        Self.processingJMenu_ImageToolJFrame = New JMenu.jinit_JMenu()
        Self.analyzeJMenuItem_ImageToolJFrame = New JMenuItem.jinit_JMenuItem()
        Self.generateSpriteSplitterMenuItem_ImageToolJFrame = New JMenuItem.jinit_JMenuItem()
        Self.generateRotationMenuItem_ImageToolJFrame = New JMenuItem.jinit_JMenuItem()
        Self.generateMirrorSpriteMenuItem_ImageToolJFrame = New JMenuItem.jinit_JMenuItem()
        Self.generateRotationSpriteJMenuItem_ImageToolJFrame = New JMenuItem.jinit_JMenuItem()
        Self.createStripImageJMenuItem_ImageToolJFrame = New JMenuItem.jinit_JMenuItem()
        Self.mirrorJMenuItem_ImageToolJFrame = New JMenuItem.jinit_JMenuItem()
        Self.scaleImagesJMenuItem_ImageToolJFrame = New JMenuItem.jinit_JMenuItem()
        Self.canvasImagesJMenuItem_ImageToolJFrame = New JMenuItem.jinit_JMenuItem()
        Self.createIconImagesJMenuItem_ImageToolJFrame = New JMenuItem.jinit_JMenuItem()
        Self.analysisActionJDialog_ImageToolJFrame.setMinimumSize(New Dimension.jinit_Dimension(350, 250))
        Self.titleJLabel_ImageToolJFrame.setText("              Color At Action Options            ")
        Self.colorRangeJLabel_ImageToolJFrame.setText("Color Range")
        Self.redJLabel_ImageToolJFrame.setText("Red:")
        Self.minJLabel_ImageToolJFrame.setText("Minimum")
        Self.maxJLabel_ImageToolJFrame.setText("Maximum")
        Self.greenJLabel_ImageToolJFrame.setText("Green:")
        Self.blueJLabel_ImageToolJFrame.setText("Blue:")
        Self.okJButton_ImageToolJFrame.setText("OK")
        Self.okJButton_ImageToolJFrame.addActionListener(New ImageToolJFrame_j1.jinit_ImageToolJFrame_j1(Self))
        Local analysisActionJDialogLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.analysisActionJDialog_ImageToolJFrame.getContentPane())
        Self.analysisActionJDialog_ImageToolJFrame.getContentPane().setLayout(analysisActionJDialogLayout)
        analysisActionJDialogLayout.setHorizontalGroup(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(analysisActionJDialogLayout.createSequentialGroup().addContainerGap().add(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(analysisActionJDialogLayout.createSequentialGroup().add(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(Self.blueJLabel_ImageToolJFrame).add(Self.greenJLabel_ImageToolJFrame).add(Self.redJLabel_ImageToolJFrame).add(Self.colorRangeJLabel_ImageToolJFrame)).add(29, 29, 29).add(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(org_S.jc().jdesktop.layout.GroupLayout.TRAILING, Self.minJLabel_ImageToolJFrame, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, 58, JShort_S.jc().MAX_VALUE).add(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.TRAILING, False).add(org_S.jc().jdesktop.layout.GroupLayout.LEADING, Self.minBlueJTextField_ImageToolJFrame).add(org_S.jc().jdesktop.layout.GroupLayout.LEADING, Self.minGreenJTextField_ImageToolJFrame).add(org_S.jc().jdesktop.layout.GroupLayout.LEADING, Self.minRedJTextField_ImageToolJFrame, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, 42, JShort_S.jc().MAX_VALUE).add(org_S.jc().jdesktop.layout.GroupLayout.LEADING, Self.okJButton_ImageToolJFrame))).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.TRAILING).add(org_S.jc().jdesktop.layout.GroupLayout.LEADING, analysisActionJDialogLayout.createSequentialGroup().add(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.TRAILING, False).add(org_S.jc().jdesktop.layout.GroupLayout.LEADING, Self.maxRedJTextField_ImageToolJFrame).add(org_S.jc().jdesktop.layout.GroupLayout.LEADING, analysisActionJDialogLayout.createSequentialGroup().add(1, 1, 1).add(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(Self.maxBlueJTextField_ImageToolJFrame).add(Self.maxGreenJTextField_ImageToolJFrame, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, 43, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE)))).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED, 17, JShort_S.jc().MAX_VALUE)).add(org_S.jc().jdesktop.layout.GroupLayout.LEADING, Self.maxJLabel_ImageToolJFrame, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, 61, JShort_S.jc().MAX_VALUE)).addContainerGap()).add(org_S.jc().jdesktop.layout.GroupLayout.TRAILING, analysisActionJDialogLayout.createSequentialGroup().add(Self.titleJLabel_ImageToolJFrame).add(25, 25, 25)))))
        analysisActionJDialogLayout.setVerticalGroup(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(analysisActionJDialogLayout.createSequentialGroup().add(Self.titleJLabel_ImageToolJFrame).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.BASELINE).add(Self.minJLabel_ImageToolJFrame).add(Self.colorRangeJLabel_ImageToolJFrame).add(Self.maxJLabel_ImageToolJFrame)).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.TRAILING).add(Self.redJLabel_ImageToolJFrame).add(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.BASELINE).add(Self.minRedJTextField_ImageToolJFrame, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(Self.maxRedJTextField_ImageToolJFrame, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE))).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.TRAILING).add(Self.greenJLabel_ImageToolJFrame).add(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.BASELINE).add(Self.minGreenJTextField_ImageToolJFrame, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(Self.maxGreenJTextField_ImageToolJFrame, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE))).addPreferredGap(org_S.jc().jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.TRAILING).add(Self.blueJLabel_ImageToolJFrame).add(analysisActionJDialogLayout.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.BASELINE).add(Self.minBlueJTextField_ImageToolJFrame, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(Self.maxBlueJTextField_ImageToolJFrame, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE))).add(16, 16, 16).add(Self.okJButton_ImageToolJFrame).addContainerGap(org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
        Self.setDefaultCloseOperation(WindowConstants_S.jc().EXIT_ON_CLOSE)
        Self.getContentPane().setLayout(New GridLayout.jinit_GridLayout(1, 0))
        Self.jPanel1_ImageToolJFrame.setLayout(New GridLayout.jinit_GridLayout(1, 0))
        Self.getContentPane().add(Self.jPanel1_ImageToolJFrame)
        Self.fileJMenu_ImageToolJFrame.setText("File")
        Self.fileJMenu_ImageToolJFrame.addActionListener(New ImageToolJFrame_j2.jinit_ImageToolJFrame_j2(Self))
        Self.openImageJMenuItem_ImageToolJFrame.setText("Open")
        Self.openImageJMenuItem_ImageToolJFrame.addActionListener(New ImageToolJFrame_j3.jinit_ImageToolJFrame_j3(Self))
        Self.fileJMenu_ImageToolJFrame.add(Self.openImageJMenuItem_ImageToolJFrame)
        Self.mainJMenuBar_ImageToolJFrame.add(Self.fileJMenu_ImageToolJFrame)
        Self.processingJMenu_ImageToolJFrame.setText("Processing")
        Self.processingJMenu_ImageToolJFrame.addActionListener(New ImageToolJFrame_j4.jinit_ImageToolJFrame_j4(Self))
        Self.analyzeJMenuItem_ImageToolJFrame.setText("Image Analyze")
        Self.analyzeJMenuItem_ImageToolJFrame.addActionListener(New ImageToolJFrame_j5.jinit_ImageToolJFrame_j5(Self))
        Self.processingJMenu_ImageToolJFrame.add(Self.analyzeJMenuItem_ImageToolJFrame)
        Self.generateMirrorSpriteMenuItem_ImageToolJFrame.setText("Mirror Sprite Generator")
        Self.generateMirrorSpriteMenuItem_ImageToolJFrame.addActionListener(New ImageToolJFrame_j6.jinit_ImageToolJFrame_j6(Self))
        Self.processingJMenu_ImageToolJFrame.add(Self.generateMirrorSpriteMenuItem_ImageToolJFrame)
        Self.generateRotationSpriteJMenuItem_ImageToolJFrame.setText("Rotation Sprite Generator")
        Self.generateRotationSpriteJMenuItem_ImageToolJFrame.addActionListener(New ImageToolJFrame_j7.jinit_ImageToolJFrame_j7(Self))
        Self.processingJMenu_ImageToolJFrame.add(Self.generateRotationSpriteJMenuItem_ImageToolJFrame)
        Self.generateSpriteSplitterMenuItem_ImageToolJFrame.setText("Sprite Splitter Generator")
        Self.generateSpriteSplitterMenuItem_ImageToolJFrame.addActionListener(New ImageToolJFrame_j8.jinit_ImageToolJFrame_j8(Self))
        Self.processingJMenu_ImageToolJFrame.add(Self.generateSpriteSplitterMenuItem_ImageToolJFrame)
        Self.generateRotationMenuItem_ImageToolJFrame.setText("Rotate Image Generator")
        Self.generateRotationMenuItem_ImageToolJFrame.addActionListener(New ImageToolJFrame_j9.jinit_ImageToolJFrame_j9(Self))
        Self.processingJMenu_ImageToolJFrame.add(Self.generateRotationMenuItem_ImageToolJFrame)
        Self.createStripImageJMenuItem_ImageToolJFrame.setText("Multi Image Unifier")
        Self.createStripImageJMenuItem_ImageToolJFrame.addActionListener(New ImageToolJFrame_j10.jinit_ImageToolJFrame_j10(Self))
        Self.processingJMenu_ImageToolJFrame.add(Self.createStripImageJMenuItem_ImageToolJFrame)
        Self.mirrorJMenuItem_ImageToolJFrame.setText("Mirror Image(s)")
        Self.mirrorJMenuItem_ImageToolJFrame.addActionListener(New ImageToolJFrame_j11.jinit_ImageToolJFrame_j11(Self))
        Self.processingJMenu_ImageToolJFrame.add(Self.mirrorJMenuItem_ImageToolJFrame)
        Self.scaleImagesJMenuItem_ImageToolJFrame.setText("Scale Image(s)")
        Self.scaleImagesJMenuItem_ImageToolJFrame.addActionListener(New ImageToolJFrame_j12.jinit_ImageToolJFrame_j12(Self))
        Self.processingJMenu_ImageToolJFrame.add(Self.scaleImagesJMenuItem_ImageToolJFrame)
        Self.canvasImagesJMenuItem_ImageToolJFrame.setText("Canvas Image(s)")
        Self.canvasImagesJMenuItem_ImageToolJFrame.addActionListener(New ImageToolJFrame_j13.jinit_ImageToolJFrame_j13(Self))
        Self.processingJMenu_ImageToolJFrame.add(Self.canvasImagesJMenuItem_ImageToolJFrame)
        Self.createIconImagesJMenuItem_ImageToolJFrame.setText("Create Icon Image(s)")
        Self.createIconImagesJMenuItem_ImageToolJFrame.addActionListener(New ImageToolJFrame_j14.jinit_ImageToolJFrame_j14(Self))
        Self.processingJMenu_ImageToolJFrame.add(Self.createIconImagesJMenuItem_ImageToolJFrame)
        Self.mainJMenuBar_ImageToolJFrame.add(Self.processingJMenu_ImageToolJFrame)
        Self.setJMenuBar(Self.mainJMenuBar_ImageToolJFrame)
        Self.pack()
    End Method
    

    Method createStripImageJMenuItemActionPerformed(evt:ActionEvent)
        Try
            Local imageUnifierJPanel_l:ImageUnifierJPanel = New ImageUnifierJPanel.jinit_ImageUnifierJPanel(Self.imageProcessorInput_ImageToolJFrame_t)
            Self.jPanel1_ImageToolJFrame.removeAll()
            Self.jPanel1_ImageToolJFrame.add(imageUnifierJPanel_l)
            Self.jPanel1_ImageToolJFrame.updateUI()
            ImageToolJFrame_S.jc().imageProcessorInputCompositeInterface_t = imageUnifierJPanel_l
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageToolJFrame_t.EXCEPTION, Self, "createStripImageJMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method okJButtonActionPerformed(evt:ActionEvent)
        Try
            Self.logUtil_t.putF("Starting", Self, "okJButtonActionPerformed")
            Local imageAnalysisResultsArray:ImageAnalysisResults[] = ImageAnalysis_S.getInstance().process(Self.imageProcessorInput_ImageToolJFrame_t.getBufferedImageArray(), Self.getColorRangeInterface())
            Self.jPanel1_ImageToolJFrame.removeAll()
            Self.jPanel1_ImageToolJFrame.add(New ImageAnalysisResultsJPanel.jinit_ImageAnalysisResultsJPanel(imageAnalysisResultsArray))
            Self.jPanel1_ImageToolJFrame.updateUI()
            Self.analysisActionJDialog_ImageToolJFrame.setVisible(False)
            ImageToolJFrame_S.jc().imageProcessorInputCompositeInterface_t = Null
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageToolJFrame_t.EXCEPTION, Self, "okJButtonActionPerformed", e)
        End Try
    End Method
    

    Method processingJMenuActionPerformed(evt:ActionEvent)
    End Method
    

    Method openImageJMenuItemActionPerformed(evt:ActionEvent)
        Try
            Self.logUtil_t.putF("Starting", Self, "openImageJMenuItemActionPerformed")
            Self.fileJDialog_ImageToolJFrame_t.setVisible(True)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageToolJFrame_t.EXCEPTION, Self, "openImageJMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method onFiles(files:File[])
        Try
            Self.logUtil_t.putF(("Reading " + String(files.Length)) + " files.", Self, "onFiles")
            Arrays_S.sort(files, New ImageToolJFrame_j15.jinit_ImageToolJFrame_j15(Self))
            Local bufferedImageArray:BufferedImage[] = New BufferedImage[files.Length]
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < files.Length
                bufferedImageArray[index] = ImageIO_S.read(files[index])
                If bufferedImageArray[index] = Null Then
                    Throw New Exception.jinit_Exception("Unable to read file: " + JR.str(files[index].getPath()))
                End If
                    index :+ 1
                Wend
            End If
            Self.imageProcessorInput_ImageToolJFrame_t = New ImageProcessorInput.jinit_ImageProcessorInput(files, bufferedImageArray)
            Self.fileJDialog_ImageToolJFrame_t.setVisible(False)
            If ImageToolJFrame_S.jc().imageProcessorInputCompositeInterface_t <> Null Then
                ImageToolJFrame_S.jc().imageProcessorInputCompositeInterface_t.setImageProcessorInput(Self.imageProcessorInput_ImageToolJFrame_t)
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageToolJFrame_t.EXCEPTION, Self, "onFiles", e)
        End Try
    End Method
    

    Method fileJMenuActionPerformed(evt:ActionEvent)
    End Method
    

    Method analyzeJMenuItemActionPerformed(evt:ActionEvent)
        Try
            Self.logUtil_t.putF("Starting", Self, "analyzeJMenuItemActionPerformed")
            Self.analysisActionJDialog_ImageToolJFrame.setVisible(True)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageToolJFrame_t.EXCEPTION, Self, "analyzeJMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method generateRotationSpriteJMenuItemActionPerformed(evt:ActionEvent)
        Try
            Self.logUtil_t.putF("Starting", Self, "generateRotationSpriteJMenuItemActionPerformed")
            Local spriteImageJPanel:RotationSpriteImageJPanel = New RotationSpriteImageJPanel.jinit_RotationSpriteImageJPanel(Self.imageProcessorInput_ImageToolJFrame_t)
            Self.jPanel1_ImageToolJFrame.removeAll()
            Self.jPanel1_ImageToolJFrame.add(spriteImageJPanel)
            Self.jPanel1_ImageToolJFrame.updateUI()
            ImageToolJFrame_S.jc().imageProcessorInputCompositeInterface_t = spriteImageJPanel
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageToolJFrame_t.EXCEPTION, Self, "generateRotationSpriteJMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method generateSpriteSplitterMenuItemActionPerformed(evt:ActionEvent)
        Try
            Self.logUtil_t.putF("Starting", Self, "generateRotationSpriteJMenuItemActionPerformed")
            Local imageJPanel:SpriteSplitterImageJPanel = New SpriteSplitterImageJPanel.jinit_SpriteSplitterImageJPanel(Self.imageProcessorInput_ImageToolJFrame_t)
            Self.jPanel1_ImageToolJFrame.removeAll()
            Self.jPanel1_ImageToolJFrame.add(imageJPanel)
            Self.jPanel1_ImageToolJFrame.updateUI()
            ImageToolJFrame_S.jc().imageProcessorInputCompositeInterface_t = imageJPanel
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageToolJFrame_t.EXCEPTION, Self, "generateRotationMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method generateRotationMenuItemActionPerformed(evt:ActionEvent)
        Try
            Self.logUtil_t.putF("Starting", Self, "generateRotationSpriteJMenuItemActionPerformed")
            Local rotationImageJPanel_l:RotationImageJPanel = New RotationImageJPanel.jinit_RotationImageJPanel(Self.imageProcessorInput_ImageToolJFrame_t)
            Self.jPanel1_ImageToolJFrame.removeAll()
            Self.jPanel1_ImageToolJFrame.add(rotationImageJPanel_l)
            Self.jPanel1_ImageToolJFrame.updateUI()
            ImageToolJFrame_S.jc().imageProcessorInputCompositeInterface_t = rotationImageJPanel_l
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageToolJFrame_t.EXCEPTION, Self, "generateRotationMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method scaleImagesJMenuItemActionPerformed(evt:ActionEvent)
        Try
            Self.logUtil_t.putF(Self.commonStrings_ImageToolJFrame_t.START, Self, "scaleImagesJMenuItemActionPerformed")
            Local resizeImageJPanel_l:ResizeImageJPanel = New ResizeImageJPanel.jinit_ResizeImageJPanel(Self.imageProcessorInput_ImageToolJFrame_t)
            Self.jPanel1_ImageToolJFrame.removeAll()
            Self.jPanel1_ImageToolJFrame.add(resizeImageJPanel_l)
            Self.jPanel1_ImageToolJFrame.updateUI()
            ImageToolJFrame_S.jc().imageProcessorInputCompositeInterface_t = resizeImageJPanel_l
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageToolJFrame_t.EXCEPTION, Self, "scaleImagesJMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method createIconsJMenuItemActionPerformed(evt:ActionEvent)
        Try
            Self.logUtil_t.putF(Self.commonStrings_ImageToolJFrame_t.START, Self, "createIconsJMenuItemActionPerformed")
            Local createIconImagesJPanel_l:CreateIconImagesJPanel = New CreateIconImagesJPanel.jinit_CreateIconImagesJPanel(Self.imageProcessorInput_ImageToolJFrame_t)
            Self.jPanel1_ImageToolJFrame.removeAll()
            Self.jPanel1_ImageToolJFrame.add(createIconImagesJPanel_l)
            Self.jPanel1_ImageToolJFrame.updateUI()
            ImageToolJFrame_S.jc().imageProcessorInputCompositeInterface_t = createIconImagesJPanel_l
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageToolJFrame_t.EXCEPTION, Self, "scaleImagesJMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method canvasImagesJMenuItemActionPerformed(evt:ActionEvent)
        Try
            Self.logUtil_t.putF(Self.commonStrings_ImageToolJFrame_t.START, Self, "canvasImagesJMenuItemActionPerformed")
            Local resizeImageJPanel_l:CanvasImageJPanel = New CanvasImageJPanel.jinit_CanvasImageJPanel(Self.imageProcessorInput_ImageToolJFrame_t)
            Self.jPanel1_ImageToolJFrame.removeAll()
            Self.jPanel1_ImageToolJFrame.add(resizeImageJPanel_l)
            Self.jPanel1_ImageToolJFrame.updateUI()
            ImageToolJFrame_S.jc().imageProcessorInputCompositeInterface_t = resizeImageJPanel_l
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageToolJFrame_t.EXCEPTION, Self, "scaleImagesJMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method generateMirrorSpriteMenuItemActionPerformed(evt:ActionEvent)
        Try
            Self.logUtil_t.putF("Starting", Self, "generateMirrorSpriteJMenuItemActionPerformed")
            Local spriteImageJPanel:MirrorSpriteImageJPanel = New MirrorSpriteImageJPanel.jinit_MirrorSpriteImageJPanel(Self.imageProcessorInput_ImageToolJFrame_t)
            Self.jPanel1_ImageToolJFrame.removeAll()
            Self.jPanel1_ImageToolJFrame.add(spriteImageJPanel)
            Self.jPanel1_ImageToolJFrame.updateUI()
            ImageToolJFrame_S.jc().imageProcessorInputCompositeInterface_t = spriteImageJPanel
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageToolJFrame_t.EXCEPTION, Self, "generateMirrorSpriteJMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method mirrorJMenuItemActionPerformed(evt:ActionEvent)
        Try
            Self.logUtil_t.putF("Starting", Self, "generateMirrorJMenuItemActionPerformed")
            Local mirrorImageJPanel_l:MirrorImageJPanel = New MirrorImageJPanel.jinit_MirrorImageJPanel(Self.imageProcessorInput_ImageToolJFrame_t)
            Self.jPanel1_ImageToolJFrame.removeAll()
            Self.jPanel1_ImageToolJFrame.add(mirrorImageJPanel_l)
            Self.jPanel1_ImageToolJFrame.updateUI()
            ImageToolJFrame_S.jc().imageProcessorInputCompositeInterface_t = mirrorImageJPanel_l
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageToolJFrame_t.EXCEPTION, Self, "generateMirrorJMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method getColorRangeInterface:ColorRangeInterface()
        Local colorRangeInterface_l:ColorRangeInterface = ColorRangeInterface(New ColorRange.jinit_ColorRange())
        colorRangeInterface_l.setMinRed(New JInteger.jinit_JInteger(Self.getMinRedJTextField().getText()).intValue())
        colorRangeInterface_l.setMaxRed(New JInteger.jinit_JInteger(Self.getMaxRedJTextField().getText()).intValue())
        colorRangeInterface_l.setMinGreen(New JInteger.jinit_JInteger(Self.getMinGreenJTextField().getText()).intValue())
        colorRangeInterface_l.setMaxGreen(New JInteger.jinit_JInteger(Self.getMaxGreenJTextField().getText()).intValue())
        colorRangeInterface_l.setMinBlue(New JInteger.jinit_JInteger(Self.getMinBlueJTextField().getText()).intValue())
        colorRangeInterface_l.setMaxBlue(New JInteger.jinit_JInteger(Self.getMaxBlueJTextField().getText()).intValue())
        Return colorRangeInterface_l
    End Method
    

    Method getMaxBlueJTextField:JTextField()
        Return Self.maxBlueJTextField_ImageToolJFrame
    End Method
    

    Method setMaxBlueJTextField(maxBlueJTextField:JTextField)
        Self.maxBlueJTextField_ImageToolJFrame = Self.maxBlueJTextField_ImageToolJFrame
    End Method
    

    Method getMaxGreenJTextField:JTextField()
        Return Self.maxGreenJTextField_ImageToolJFrame
    End Method
    

    Method setMaxGreenJTextField(maxGreenJTextField:JTextField)
        Self.maxGreenJTextField_ImageToolJFrame = Self.maxGreenJTextField_ImageToolJFrame
    End Method
    

    Method getMaxRedJTextField:JTextField()
        Return Self.maxRedJTextField_ImageToolJFrame
    End Method
    

    Method setMaxRedJTextField(maxRedJTextField:JTextField)
        Self.maxRedJTextField_ImageToolJFrame = Self.maxRedJTextField_ImageToolJFrame
    End Method
    

    Method getMinBlueJTextField:JTextField()
        Return Self.minBlueJTextField_ImageToolJFrame
    End Method
    

    Method setMinBlueJTextField(minBlueJTextField:JTextField)
        Self.minBlueJTextField_ImageToolJFrame = Self.minBlueJTextField_ImageToolJFrame
    End Method
    

    Method getMinGreenJTextField:JTextField()
        Return Self.minGreenJTextField_ImageToolJFrame
    End Method
    

    Method setMinGreenJTextField(minGreenJTextField:JTextField)
        Self.minGreenJTextField_ImageToolJFrame = Self.minGreenJTextField_ImageToolJFrame
    End Method
    

    Method getMinRedJTextField:JTextField()
        Return Self.minRedJTextField_ImageToolJFrame
    End Method
    

    Method setMinRedJTextField(minRedJTextField:JTextField)
        Self.minRedJTextField_ImageToolJFrame = Self.minRedJTextField_ImageToolJFrame
    End Method
End Type

Type ImageToolJFrame_S
    Global jinst:ImageToolJFrame_S
    Field imageProcessorInputCompositeInterface_t:ImageProcessorInputCompositeInterface

    Function jc:ImageToolJFrame_S()
        If jinst = Null Then
            jinst = New ImageToolJFrame_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type ImageToolJFrame_j1 Extends ActionListener
    Field jouter:ImageToolJFrame

    Method jinit_ImageToolJFrame_j1:ImageToolJFrame_j1(jouter:ImageToolJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.okJButtonActionPerformed(evt)
            End Method
End Type

Type ImageToolJFrame_j2 Extends ActionListener
    Field jouter:ImageToolJFrame

    Method jinit_ImageToolJFrame_j2:ImageToolJFrame_j2(jouter:ImageToolJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.fileJMenuActionPerformed(evt)
            End Method
End Type

Type ImageToolJFrame_j3 Extends ActionListener
    Field jouter:ImageToolJFrame

    Method jinit_ImageToolJFrame_j3:ImageToolJFrame_j3(jouter:ImageToolJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.openImageJMenuItemActionPerformed(evt)
            End Method
End Type

Type ImageToolJFrame_j4 Extends ActionListener
    Field jouter:ImageToolJFrame

    Method jinit_ImageToolJFrame_j4:ImageToolJFrame_j4(jouter:ImageToolJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.processingJMenuActionPerformed(evt)
            End Method
End Type

Type ImageToolJFrame_j5 Extends ActionListener
    Field jouter:ImageToolJFrame

    Method jinit_ImageToolJFrame_j5:ImageToolJFrame_j5(jouter:ImageToolJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.analyzeJMenuItemActionPerformed(evt)
            End Method
End Type

Type ImageToolJFrame_j6 Extends ActionListener
    Field jouter:ImageToolJFrame

    Method jinit_ImageToolJFrame_j6:ImageToolJFrame_j6(jouter:ImageToolJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.generateMirrorSpriteMenuItemActionPerformed(evt)
            End Method
End Type

Type ImageToolJFrame_j7 Extends ActionListener
    Field jouter:ImageToolJFrame

    Method jinit_ImageToolJFrame_j7:ImageToolJFrame_j7(jouter:ImageToolJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.generateRotationSpriteJMenuItemActionPerformed(evt)
            End Method
End Type

Type ImageToolJFrame_j8 Extends ActionListener
    Field jouter:ImageToolJFrame

    Method jinit_ImageToolJFrame_j8:ImageToolJFrame_j8(jouter:ImageToolJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.generateSpriteSplitterMenuItemActionPerformed(evt)
            End Method
End Type

Type ImageToolJFrame_j9 Extends ActionListener
    Field jouter:ImageToolJFrame

    Method jinit_ImageToolJFrame_j9:ImageToolJFrame_j9(jouter:ImageToolJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.generateRotationMenuItemActionPerformed(evt)
            End Method
End Type

Type ImageToolJFrame_j10 Extends ActionListener
    Field jouter:ImageToolJFrame

    Method jinit_ImageToolJFrame_j10:ImageToolJFrame_j10(jouter:ImageToolJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.createStripImageJMenuItemActionPerformed(evt)
            End Method
End Type

Type ImageToolJFrame_j11 Extends ActionListener
    Field jouter:ImageToolJFrame

    Method jinit_ImageToolJFrame_j11:ImageToolJFrame_j11(jouter:ImageToolJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.mirrorJMenuItemActionPerformed(evt)
            End Method
End Type

Type ImageToolJFrame_j12 Extends ActionListener
    Field jouter:ImageToolJFrame

    Method jinit_ImageToolJFrame_j12:ImageToolJFrame_j12(jouter:ImageToolJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.scaleImagesJMenuItemActionPerformed(evt)
            End Method
End Type

Type ImageToolJFrame_j13 Extends ActionListener
    Field jouter:ImageToolJFrame

    Method jinit_ImageToolJFrame_j13:ImageToolJFrame_j13(jouter:ImageToolJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.canvasImagesJMenuItemActionPerformed(evt)
            End Method
End Type

Type ImageToolJFrame_j14 Extends ActionListener
    Field jouter:ImageToolJFrame

    Method jinit_ImageToolJFrame_j14:ImageToolJFrame_j14(jouter:ImageToolJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.createIconsJMenuItemActionPerformed(evt)
            End Method
End Type

Type ImageToolJFrame_j15 Extends JObject Implements Comparator
    Field jouter:ImageToolJFrame

    Method jinit_ImageToolJFrame_j15:ImageToolJFrame_j15(jouter:ImageToolJFrame)
        Self.jouter = jouter
        Return Self
    End Method


                Method compare:Int(file1:File, file2:File)
                    Local fileNameIndexValue1:Int = Self.extractIndexNumberIfAnyFromFileName(file1.getName())
                    Local fileNameIndexValue2:Int = Self.extractIndexNumberIfAnyFromFileName(file2.getName())
                    Return (fileNameIndexValue1 - fileNameIndexValue2)
                End Method


                Method extractIndexNumberIfAnyFromFileName:Int(name:String)
                    Local i:Int = 0
                    Try
                        Local start:Int = JR.lastIndexOf(name, Chr(Asc("_"))) + 1
                        Local end_:Int = JR.lastIndexOf(name, Chr(Asc(".")))
                        Local number:String = (name)[start..end_]
                        i = JInteger_S.parseInt(number)
                    Catch e:Exception
                        i = 0
                    End Try
                    Return i
                End Method
End Type

