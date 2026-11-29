' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses JPanel JButton JList GridLayout Font LinesGraphicItem MouseAdapter MouseEvent ToolFactory

Type ToolJPanel Extends JPanel
    Field arcJButton_ToolJPanel:JButton
    Field charJButton_ToolJPanel:JButton
    Field colorJList_ToolJPanel:JList
    Field colorJPanel_ToolJPanel:JPanel
    Field dottedArcJButton_ToolJPanel:JButton
    Field dottedFillArcJButton_ToolJPanel:JButton
    Field dottedFillRectJButton_ToolJPanel:JButton
    Field dottedFillRountRectJButton_ToolJPanel:JButton
    Field dottedLineJButton_ToolJPanel:JButton
    Field dottedRectButton_ToolJPanel:JButton
    Field fillArcJButton_ToolJPanel:JButton
    Field fillRectJButton_ToolJPanel:JButton
    Field fillRoundRectJButton_ToolJPanel:JButton
    Field imageJButton_ToolJPanel:JButton
    Field lineJButton_ToolJPanel:JButton
    Field rectJButton_ToolJPanel:JButton
    Field roundRectJButton_ToolJPanel:JButton
    Field stringJButton_ToolJPanel:JButton
    

    Method jinit_ToolJPanel:ToolJPanel()
        Self.jinit_JPanel()
        Self.initComponents()
        Return Self
    End Method
    

    Method initComponents()
        Self.lineJButton_ToolJPanel = New JButton.jinit_JButton()
        Self.rectJButton_ToolJPanel = New JButton.jinit_JButton()
        Self.arcJButton_ToolJPanel = New JButton.jinit_JButton()
        Self.stringJButton_ToolJPanel = New JButton.jinit_JButton()
        Self.charJButton_ToolJPanel = New JButton.jinit_JButton()
        Self.roundRectJButton_ToolJPanel = New JButton.jinit_JButton()
        Self.imageJButton_ToolJPanel = New JButton.jinit_JButton()
        Self.fillArcJButton_ToolJPanel = New JButton.jinit_JButton()
        Self.fillRectJButton_ToolJPanel = New JButton.jinit_JButton()
        Self.fillRoundRectJButton_ToolJPanel = New JButton.jinit_JButton()
        Self.dottedLineJButton_ToolJPanel = New JButton.jinit_JButton()
        Self.dottedRectButton_ToolJPanel = New JButton.jinit_JButton()
        Self.dottedArcJButton_ToolJPanel = New JButton.jinit_JButton()
        Self.dottedFillRectJButton_ToolJPanel = New JButton.jinit_JButton()
        Self.dottedFillArcJButton_ToolJPanel = New JButton.jinit_JButton()
        Self.dottedFillRountRectJButton_ToolJPanel = New JButton.jinit_JButton()
        Self.colorJPanel_ToolJPanel = New JPanel.jinit_JPanel()
        Self.colorJList_ToolJPanel = New JList.jinit_JList()
        Self.setLayout(New GridLayout.jinit_GridLayout(17, 1))
        Self.lineJButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.lineJButton_ToolJPanel.setText(LinesGraphicItem_S.getStaticName())
        Self.lineJButton_ToolJPanel.addMouseListener(New ToolJPanel_j1.jinit_ToolJPanel_j1(Self))
        Self.add(Self.lineJButton_ToolJPanel)
        Self.rectJButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.rectJButton_ToolJPanel.setText("Rect")
        Self.rectJButton_ToolJPanel.addMouseListener(New ToolJPanel_j2.jinit_ToolJPanel_j2(Self))
        Self.add(Self.rectJButton_ToolJPanel)
        Self.arcJButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.arcJButton_ToolJPanel.setText("Arc")
        Self.arcJButton_ToolJPanel.addMouseListener(New ToolJPanel_j3.jinit_ToolJPanel_j3(Self))
        Self.add(Self.arcJButton_ToolJPanel)
        Self.stringJButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.stringJButton_ToolJPanel.setText("String")
        Self.stringJButton_ToolJPanel.addMouseListener(New ToolJPanel_j4.jinit_ToolJPanel_j4(Self))
        Self.add(Self.stringJButton_ToolJPanel)
        Self.charJButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.charJButton_ToolJPanel.setText("Char")
        Self.charJButton_ToolJPanel.addMouseListener(New ToolJPanel_j5.jinit_ToolJPanel_j5(Self))
        Self.add(Self.charJButton_ToolJPanel)
        Self.roundRectJButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.roundRectJButton_ToolJPanel.setText("Round Rect")
        Self.roundRectJButton_ToolJPanel.addMouseListener(New ToolJPanel_j6.jinit_ToolJPanel_j6(Self))
        Self.add(Self.roundRectJButton_ToolJPanel)
        Self.imageJButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.imageJButton_ToolJPanel.setText("Image")
        Self.imageJButton_ToolJPanel.addMouseListener(New ToolJPanel_j7.jinit_ToolJPanel_j7(Self))
        Self.add(Self.imageJButton_ToolJPanel)
        Self.fillArcJButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.fillArcJButton_ToolJPanel.setText("Fill Arc")
        Self.fillArcJButton_ToolJPanel.addMouseListener(New ToolJPanel_j8.jinit_ToolJPanel_j8(Self))
        Self.add(Self.fillArcJButton_ToolJPanel)
        Self.fillRectJButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.fillRectJButton_ToolJPanel.setText("Fill Rect")
        Self.fillRectJButton_ToolJPanel.addMouseListener(New ToolJPanel_j9.jinit_ToolJPanel_j9(Self))
        Self.add(Self.fillRectJButton_ToolJPanel)
        Self.fillRoundRectJButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.fillRoundRectJButton_ToolJPanel.setText("Fill Rnd Rect")
        Self.fillRoundRectJButton_ToolJPanel.addMouseListener(New ToolJPanel_j10.jinit_ToolJPanel_j10(Self))
        Self.add(Self.fillRoundRectJButton_ToolJPanel)
        Self.dottedLineJButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.dottedLineJButton_ToolJPanel.setText("Dot Line")
        Self.dottedLineJButton_ToolJPanel.addMouseListener(New ToolJPanel_j11.jinit_ToolJPanel_j11(Self))
        Self.add(Self.dottedLineJButton_ToolJPanel)
        Self.dottedRectButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.dottedRectButton_ToolJPanel.setText("Dot Rect")
        Self.dottedRectButton_ToolJPanel.addMouseListener(New ToolJPanel_j12.jinit_ToolJPanel_j12(Self))
        Self.add(Self.dottedRectButton_ToolJPanel)
        Self.dottedArcJButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.dottedArcJButton_ToolJPanel.setText("Dot Arc")
        Self.dottedArcJButton_ToolJPanel.addMouseListener(New ToolJPanel_j13.jinit_ToolJPanel_j13(Self))
        Self.add(Self.dottedArcJButton_ToolJPanel)
        Self.dottedFillRectJButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.dottedFillRectJButton_ToolJPanel.setText("Dot Fill Rect")
        Self.dottedFillRectJButton_ToolJPanel.addMouseListener(New ToolJPanel_j14.jinit_ToolJPanel_j14(Self))
        Self.add(Self.dottedFillRectJButton_ToolJPanel)
        Self.dottedFillArcJButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.dottedFillArcJButton_ToolJPanel.setText("Dot Fill Arc")
        Self.dottedFillArcJButton_ToolJPanel.addMouseListener(New ToolJPanel_j15.jinit_ToolJPanel_j15(Self))
        Self.add(Self.dottedFillArcJButton_ToolJPanel)
        Self.dottedFillRountRectJButton_ToolJPanel.setFont(New Font.jinit_Font("Dialog", 0, 10))
        Self.dottedFillRountRectJButton_ToolJPanel.setText("Dot Fill Rnd Rect")
        Self.dottedFillRountRectJButton_ToolJPanel.addMouseListener(New ToolJPanel_j16.jinit_ToolJPanel_j16(Self))
        Self.add(Self.dottedFillRountRectJButton_ToolJPanel)
        Self.colorJPanel_ToolJPanel.setLayout(New GridLayout.jinit_GridLayout(1, 1))
        Self.colorJPanel_ToolJPanel.add(Self.colorJList_ToolJPanel)
        Self.add(Self.colorJPanel_ToolJPanel)
    End Method
    

    Method dottedFillRountRectJButtonMousePressed(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.dottedFillRountRectJButton_ToolJPanel.getText())
    End Method
    

    Method dottedFillArcJButtonMousePressed(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.dottedFillArcJButton_ToolJPanel.getText())
    End Method
    

    Method dottedFillRectJButtonMousePressed(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.dottedFillRectJButton_ToolJPanel.getText())
    End Method
    

    Method dottedArcJButtonMousePressed(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.dottedArcJButton_ToolJPanel.getText())
    End Method
    

    Method dottedRectButtonMousePressed(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.dottedRectButton_ToolJPanel.getText())
    End Method
    

    Method dottedLineJButtonMousePressed(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.dottedLineJButton_ToolJPanel.getText())
    End Method
    

    Method fillRoundRectJButtonMousePressed(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.fillRoundRectJButton_ToolJPanel.getText())
    End Method
    

    Method fillRectJButtonMousePressed(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.fillRectJButton_ToolJPanel.getText())
    End Method
    

    Method fillArcJButtonMousePressed(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.fillArcJButton_ToolJPanel.getText())
    End Method
    

    Method imageJButtonMousePressed(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.imageJButton_ToolJPanel.getText())
    End Method
    

    Method roundRectJButtonMousePressed(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.roundRectJButton_ToolJPanel.getText())
    End Method
    

    Method charJButtonMousePressed(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.charJButton_ToolJPanel.getText())
    End Method
    

    Method stringJButtonMousePressed(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.stringJButton_ToolJPanel.getText())
    End Method
    

    Method arcJButtonMousePressed(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.arcJButton_ToolJPanel.getText())
    End Method
    

    Method rectJButtonMouseClicked(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.rectJButton_ToolJPanel.getText())
    End Method
    

    Method lineJButtonMouseClicked(evt:MouseEvent)
        ToolFactory_S.getInstance().setSelectedTool(Self.lineJButton_ToolJPanel.getText())
    End Method
End Type

Type ToolJPanel_S
    Global jinst:ToolJPanel_S

    Function jc:ToolJPanel_S()
        If jinst = Null Then
            jinst = New ToolJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type ToolJPanel_j1 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j1:ToolJPanel_j1(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mouseClicked(evt:MouseEvent)
                Self.jouter.lineJButtonMouseClicked(evt)
            End Method
End Type

Type ToolJPanel_j2 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j2:ToolJPanel_j2(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mouseClicked(evt:MouseEvent)
                Self.jouter.rectJButtonMouseClicked(evt)
            End Method
End Type

Type ToolJPanel_j3 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j3:ToolJPanel_j3(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.arcJButtonMousePressed(evt)
            End Method
End Type

Type ToolJPanel_j4 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j4:ToolJPanel_j4(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.stringJButtonMousePressed(evt)
            End Method
End Type

Type ToolJPanel_j5 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j5:ToolJPanel_j5(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.charJButtonMousePressed(evt)
            End Method
End Type

Type ToolJPanel_j6 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j6:ToolJPanel_j6(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.roundRectJButtonMousePressed(evt)
            End Method
End Type

Type ToolJPanel_j7 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j7:ToolJPanel_j7(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.imageJButtonMousePressed(evt)
            End Method
End Type

Type ToolJPanel_j8 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j8:ToolJPanel_j8(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.fillArcJButtonMousePressed(evt)
            End Method
End Type

Type ToolJPanel_j9 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j9:ToolJPanel_j9(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.fillRectJButtonMousePressed(evt)
            End Method
End Type

Type ToolJPanel_j10 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j10:ToolJPanel_j10(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.fillRoundRectJButtonMousePressed(evt)
            End Method
End Type

Type ToolJPanel_j11 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j11:ToolJPanel_j11(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.dottedLineJButtonMousePressed(evt)
            End Method
End Type

Type ToolJPanel_j12 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j12:ToolJPanel_j12(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.dottedRectButtonMousePressed(evt)
            End Method
End Type

Type ToolJPanel_j13 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j13:ToolJPanel_j13(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.dottedArcJButtonMousePressed(evt)
            End Method
End Type

Type ToolJPanel_j14 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j14:ToolJPanel_j14(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.dottedFillRectJButtonMousePressed(evt)
            End Method
End Type

Type ToolJPanel_j15 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j15:ToolJPanel_j15(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.dottedFillArcJButtonMousePressed(evt)
            End Method
End Type

Type ToolJPanel_j16 Extends MouseAdapter
    Field jouter:ToolJPanel

    Method jinit_ToolJPanel_j16:ToolJPanel_j16(jouter:ToolJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.dottedFillRountRectJButtonMousePressed(evt)
            End Method
End Type

