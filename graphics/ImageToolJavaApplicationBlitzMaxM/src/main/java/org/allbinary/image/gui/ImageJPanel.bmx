' Generated Code Do Not Modify
' package org.allbinary.image.gui
' juses JPanel LogUtil CommonStrings CanvasStrings BufferedImage Graphics GroupLayout JShort

Type ImageJPanel Extends JPanel
    Field logUtil_t:LogUtil
    Field commonStrings_ImageJPanel_t:CommonStrings
    Field canvasStrings_ImageJPanel_t:CanvasStrings
    Field isDrawn_ImageJPanel:Int
    Field bufferedImage_ImageJPanel_t:BufferedImage

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ImageJPanel_t = CommonStrings_S.getInstance()
        Self.canvasStrings_ImageJPanel_t = CanvasStrings_S.getInstance()
        Self.isDrawn_ImageJPanel = False
    End Method
    

    Method jinit_ImageJPanel:ImageJPanel(bufferedImage_l:BufferedImage)
        Self.jinit_JPanel()
        Self.jfields_ImageJPanel()
        Self.initComponents()
        Self.bufferedImage_ImageJPanel_t = bufferedImage_l
        Self.setSize(Self.bufferedImage_ImageJPanel_t.getWidth(Null), Self.bufferedImage_ImageJPanel_t.getHeight(Null))
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        If (Not Self.isDrawn_ImageJPanel) Then
            Self.logUtil_t.putF(Self.commonStrings_ImageJPanel_t.START, Self, Self.canvasStrings_ImageJPanel_t.PAINT)
            graphics_l.drawImage(Self.bufferedImage_ImageJPanel_t, 0, 0, Self.bufferedImage_ImageJPanel_t.getWidth(Null), Self.bufferedImage_ImageJPanel_t.getHeight(Null), Null)
            Self.isDrawn_ImageJPanel = True
        End If
    End Method
    

    Method initComponents()
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 400, JShort_S.jc().MAX_VALUE))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 300, JShort_S.jc().MAX_VALUE))
    End Method
End Type

Type ImageJPanel_S
    Global jinst:ImageJPanel_S

    Function jc:ImageJPanel_S()
        If jinst = Null Then
            jinst = New ImageJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

