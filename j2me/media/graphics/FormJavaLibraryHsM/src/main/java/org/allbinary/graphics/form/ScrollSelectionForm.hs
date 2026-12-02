{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.graphics.form
module ScrollSelectionForm (module ScrollSelectionForm, module PaintableForm) where

import PaintableForm hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, createForm, createForm_super, createForm_impl, getNullScrollSelectionForm, getNullScrollSelectionForm_super, getNullScrollSelectionForm_impl, getNullScrollSelectionFormHorizontal, getNullScrollSelectionFormHorizontal_super, getNullScrollSelectionFormHorizontal_impl, init, init_super, init_impl, paintItemHorizontal, paintItemHorizontal_super, paintItemHorizontal_impl, paintItemVertical, paintItemVertical_super, paintItemVertical_impl, paintItemTempHorizontal, paintItemTempHorizontal_super, paintItemTempHorizontal_impl, getSelectedIndexForPointHorizontalDx, getSelectedIndexForPointHorizontalDx_super, getSelectedIndexForPointHorizontalDx_impl, getSelectedIndexForPointVerticalDx, getSelectedIndexForPointVerticalDx_super, getSelectedIndexForPointVerticalDx_impl, getSelectedIndexForPointTempHorizontalDx, getSelectedIndexForPointTempHorizontalDx_super, getSelectedIndexForPointTempHorizontalDx_impl, append, append_super, append_impl, getSelectedItem, getSelectedItem_super, getSelectedItem_impl, getItemIndex, getItemIndex_super, getItemIndex_impl, getStartIndex, getStartIndex_super, getStartIndex_impl, getSelectedIndexForPoint, getSelectedIndexForPoint_super, getSelectedIndexForPoint_impl, processInputKey, processInputKey_super, processInputKey_impl, isInForm, isInForm_super, isInForm_impl, paintItem, paintItem_super, paintItem_impl, paintUnselectedItem, paintUnselectedItem_super, paintUnselectedItem_impl, getDiffX, getDiffX_super, getDiffX_impl, getDx, getDx_super, getDx_impl, getDy, getDy_super, getDy_impl, setButtonBasicColor, setButtonBasicColor_super, setButtonBasicColor_impl, getButtonBasicColor, getButtonBasicColor_super, getButtonBasicColor_impl, nULL_SCROLL_SELECTION_FORM, nULL_SCROLL_SELECTION_HORIZONTAL_FORM, iNSIDE_FORM, iS_IN_FORM, rectangleCollisionUtil, border, halfBorder, buttonBasicColor, scrollSelectionFormFormTypeItemIndexPaintable, formTypeItemIndexDx, paintable, adjustedExtraBorder, gET_SELECTED_INDEX)
import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified ItemPaintableFactory -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified ItemIndexPaintable -- same package or java.lang
import qualified ItemIndexDx -- same package or java.lang
import qualified ItemPaintable -- same package or java.lang
import qualified FormTypeFactory -- same package or java.lang
import qualified ScrollSelectionFormTempHorizontalPaintable -- same package or java.lang
import qualified ScrollSelectionFormTempHorizontalDx -- same package or java.lang
import qualified ScrollSelectionFormVerticalPaintable -- same package or java.lang
import qualified ScrollSelectionFormVericalDx -- same package or java.lang
import qualified ScrollSelectionFormHorizontalPaintable -- same package or java.lang
import qualified ScrollSelectionFormHorizontalDx -- same package or java.lang
import qualified FormType -- same package or java.lang
import qualified ABCustomForm -- same package or java.lang
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified ABCustomItem -- org.allbinary.graphics.form.item.ABCustomItem
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified RectangleCollisionUtil -- org.allbinary.math.RectangleCollisionUtil
import qualified CommonLabels -- org.allbinary.string.CommonLabels
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified PaintableForm

default (Int, Int64, Double)

data ScrollSelectionForm = ScrollSelectionForm
    { header_ :: JavaHeader
    , base :: PaintableForm.PaintableForm
    , rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)
    , border :: IORef (Int)
    , halfBorder :: IORef (Int)
    , buttonBasicColor :: IORef (BasicColor.BasicColor)
    , scrollSelectionFormFormTypeItemIndexPaintable :: IORef (ItemIndexPaintable.ItemIndexPaintable)
    , formTypeItemIndexDx :: IORef (ItemIndexDx.ItemIndexDx)
    , paintable :: IORef (ItemPaintable.ItemPaintable)
    , adjustedExtraBorder :: IORef (Int)
    }

instance JavaNull ScrollSelectionForm where
    javaNull = javaNullRecord "ScrollSelectionForm"

instance JavaEquals ScrollSelectionForm where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ScrollSelectionForm where
    (==) = jrecordEquals

instance JavaObjectClass ScrollSelectionForm where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.form.ScrollSelectionForm"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (PaintableForm.PaintableForm) a => JavaFieldOf.JFieldOf n ScrollSelectionForm a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (RectangleCollisionUtil.RectangleCollisionUtil)) => JavaFieldOf.JFieldOf "rectangleCollisionUtil" ScrollSelectionForm a where
    jfieldOf object = object.rectangleCollisionUtil

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "border" ScrollSelectionForm a where
    jfieldOf object = object.border

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "halfBorder" ScrollSelectionForm a where
    jfieldOf object = object.halfBorder

instance (a ~ (BasicColor.BasicColor)) => JavaFieldOf.JFieldOf "buttonBasicColor" ScrollSelectionForm a where
    jfieldOf object = object.buttonBasicColor

instance (a ~ (ItemIndexPaintable.ItemIndexPaintable)) => JavaFieldOf.JFieldOf "scrollSelectionFormFormTypeItemIndexPaintable" ScrollSelectionForm a where
    jfieldOf object = object.scrollSelectionFormFormTypeItemIndexPaintable

instance (a ~ (ItemIndexDx.ItemIndexDx)) => JavaFieldOf.JFieldOf "formTypeItemIndexDx" ScrollSelectionForm a where
    jfieldOf object = object.formTypeItemIndexDx

instance (a ~ (ItemPaintable.ItemPaintable)) => JavaFieldOf.JFieldOf "paintable" ScrollSelectionForm a where
    jfieldOf object = object.paintable

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "adjustedExtraBorder" ScrollSelectionForm a where
    jfieldOf object = object.adjustedExtraBorder

{-# NOINLINE nULL_SCROLL_SELECTION_FORM #-}
nULL_SCROLL_SELECTION_FORM = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

{-# NOINLINE nULL_SCROLL_SELECTION_HORIZONTAL_FORM #-}
nULL_SCROLL_SELECTION_HORIZONTAL_FORM = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

iNSIDE_FORM :: String
iNSIDE_FORM = " inside form"

iS_IN_FORM :: String
iS_IN_FORM = "isInForm"

gET_SELECTED_INDEX :: String
gET_SELECTED_INDEX = "getSelectedIndexForPoint"

newRecord_ :: IO ScrollSelectionForm
newRecord_ = do
    base <- PaintableForm.newRecord_
    let header_ = base.header_
    rectangleCollisionUtil <- newIORef javaNull
    border <- newIORef 0
    halfBorder <- newIORef 0
    buttonBasicColor <- newIORef javaNull
    scrollSelectionFormFormTypeItemIndexPaintable <- newIORef javaNull
    formTypeItemIndexDx <- newIORef javaNull
    paintable <- newIORef javaNull
    adjustedExtraBorder <- newIORef 0
    let this = ScrollSelectionForm header_ base rectangleCollisionUtil border halfBorder buttonBasicColor scrollSelectionFormFormTypeItemIndexPaintable formTypeItemIndexDx paintable adjustedExtraBorder
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "paintItemHorizontal" (\() -> paintItemHorizontal_impl this)
    jregisterMethod header_ "paintItemVertical" (\() -> paintItemVertical_impl this)
    jregisterMethod header_ "paintItemTempHorizontal" (\() -> paintItemTempHorizontal_impl this)
    jregisterMethod header_ "getSelectedIndexForPointHorizontalDx" (\() -> getSelectedIndexForPointHorizontalDx_impl this)
    jregisterMethod header_ "getSelectedIndexForPointVerticalDx" (\() -> getSelectedIndexForPointVerticalDx_impl this)
    jregisterMethod header_ "getSelectedIndexForPointTempHorizontalDx" (\() -> getSelectedIndexForPointTempHorizontalDx_impl this)
    jregisterMethod header_ "append" (\() -> append_impl this)
    jregisterMethod header_ "getSelectedItem" (\() -> getSelectedItem_impl this)
    jregisterMethod header_ "getItemIndex" (\() -> getItemIndex_impl this)
    jregisterMethod header_ "getStartIndex" (\() -> getStartIndex_impl this)
    jregisterMethod header_ "getSelectedIndexForPoint" (\() -> getSelectedIndexForPoint_impl this)
    jregisterMethod header_ "processInputKey" (\() -> processInputKey_impl this)
    jregisterMethod header_ "isInForm" (\() -> isInForm_impl this)
    jregisterMethod header_ "paintItem" (\() -> paintItem_impl this)
    jregisterMethod header_ "paintUnselectedItem" (\() -> paintUnselectedItem_impl this)
    jregisterMethod header_ "getDiffX" (\() -> getDiffX_impl this)
    jregisterMethod header_ "getDx" (\() -> getDx_impl this)
    jregisterMethod header_ "getDy" (\() -> getDy_impl this)
    jregisterMethod header_ "setButtonBasicColor" (\() -> setButtonBasicColor_impl this)
    jregisterMethod header_ "getButtonBasicColor" (\() -> getButtonBasicColor_impl this)
    pure this

initFields_ :: ScrollSelectionForm -> IO ()
initFields_ this = do
    jset this.rectangleCollisionUtil =<< (RectangleCollisionUtil.getInstance)
    jset this.scrollSelectionFormFormTypeItemIndexPaintable =<< (ItemIndexPaintable.getInstance)
    jset this.formTypeItemIndexDx =<< (ItemIndexDx.getInstance)
    jset this.paintable =<< (fmap (\value_ -> javaCast value_ :: ItemPaintable.ItemPaintable) (ItemPaintableFactory.getInstance))
    pure ()


createForm :: String -> JavaArray (ABCustomItem.ABCustomItem) -> ItemPaintableFactory.ItemPaintableFactory -> Int -> BasicColor.BasicColor -> BasicColor.BasicColor -> IO (PaintableForm.PaintableForm)
createForm title items formPaintableFactory border backgroundBasicColor foregroundBasicColor = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            logUtil <- (LogUtil.getInstance)
            Control.Monad.void (LogUtil.put logUtil (jget (commonStrings).eXCEPTION) logUtil (jget (commonStrings).eXCEPTION) e)
            javaReturn =<< (PaintableForm.getNullPaintableForm)
            ) $ do
            if (formPaintableFactory == (jio (ItemPaintableFactory.getInstance))) then do
                javaReturn =<< (fmap (\value_ -> javaCast value_ :: PaintableForm.PaintableForm) (new_7 title items formPaintableFactory border (Prelude.negate 3) backgroundBasicColor foregroundBasicColor))
            else do
                commonStrings <- (CommonStrings.getInstance)
                logUtil <- (LogUtil.getInstance)
                Control.Monad.void (LogUtil.putF logUtil (jget (commonStrings).eXCEPTION) logUtil (jget (commonStrings).eXCEPTION))
                javaReturn =<< (PaintableForm.getNullPaintableForm)


getNullScrollSelectionForm :: IO (ScrollSelectionForm)
getNullScrollSelectionForm = do
        readIORef ScrollSelectionForm.nULL_SCROLL_SELECTION_FORM >>= \javaGuardValue_ -> when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue <- (fmap jtoObject (ScrollSelectionForm.createForm (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) (jnewArray (0) javaNull) (jio (ItemPaintableFactory.getInstance)) 0 (jget ((jio (BasicColorFactory.getInstance))).bLACK) (jget ((jio (BasicColorFactory.getInstance))).wHITE)))
            jset ScrollSelectionForm.nULL_SCROLL_SELECTION_FORM (assignedValue)
        jpure ((javaCast (jget ScrollSelectionForm.nULL_SCROLL_SELECTION_FORM) :: ScrollSelectionForm))


getNullScrollSelectionFormHorizontal :: IO (ScrollSelectionForm)
getNullScrollSelectionFormHorizontal = do
        readIORef ScrollSelectionForm.nULL_SCROLL_SELECTION_HORIZONTAL_FORM >>= \javaGuardValue_ -> when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue <- (fmap jtoObject (ScrollSelectionForm.createForm (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) (jnewArray (0) javaNull) (jio (ItemPaintableFactory.getInstance)) 0 (jget ((jio (BasicColorFactory.getInstance))).bLACK) (jget ((jio (BasicColorFactory.getInstance))).wHITE)))
            jset ScrollSelectionForm.nULL_SCROLL_SELECTION_HORIZONTAL_FORM (assignedValue)
        jpure ((javaCast (jget ScrollSelectionForm.nULL_SCROLL_SELECTION_HORIZONTAL_FORM) :: ScrollSelectionForm))

new_7 :: String -> JavaArray (ABCustomItem.ABCustomItem) -> ItemPaintableFactory.ItemPaintableFactory -> Int -> Int -> BasicColor.BasicColor -> BasicColor.BasicColor -> IO ScrollSelectionForm
new_7 title items formPaintableFactory border adjustedExtraBorder backgroundBasicColor foregroundBasicColor = do
    this <- newRecord_
    init_7 this title items formPaintableFactory border adjustedExtraBorder backgroundBasicColor foregroundBasicColor
    pure this

init_7 :: ScrollSelectionForm -> String -> JavaArray (ABCustomItem.ABCustomItem) -> ItemPaintableFactory.ItemPaintableFactory -> Int -> Int -> BasicColor.BasicColor -> BasicColor.BasicColor -> IO ()
init_7 this title items formPaintableFactory border adjustedExtraBorder backgroundBasicColor foregroundBasicColor = do
        PaintableForm.init_4 this.base (title) (items) (backgroundBasicColor) (foregroundBasicColor)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).adjustedExtraBorder (adjustedExtraBorder)
        jset (this).buttonBasicColor (foregroundBasicColor)
        jset (this).border (border)
        jset (this).halfBorder (((border `Data.Bits.shiftR` 1)))
        assignedValue <- (ItemPaintableFactory.getInstanceItemPaintable formPaintableFactory (javaCast this))
        jset (this).paintable (assignedValue)
        pure ()


-- throws Exception
init :: (JavaObjectClass this_) => this_ -> Rectangle.Rectangle -> FormType.FormType -> IO (())
init object_ a1 a2 = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: ScrollSelectionForm))) () a1 a2

init_super :: (JavaObjectClass this_) => this_ -> Rectangle.Rectangle -> FormType.FormType -> IO (())
init_super object_ a1 a2 = (init_impl (javaCast object_ :: ScrollSelectionForm)) a1 a2

init_impl :: ScrollSelectionForm -> Rectangle.Rectangle -> FormType.FormType -> IO (())
init_impl this rectangle formType = do
        Control.Monad.void (PaintableForm.init_super this.base rectangle formType)
        formTypeFactory <- (FormTypeFactory.getInstance)
        if (formType == (jget (formTypeFactory).hORIZONTAL_FORM)) then do
            assignedValue <- (fmap (\value_ -> javaCast value_ :: ItemIndexPaintable.ItemIndexPaintable) (ScrollSelectionFormHorizontalPaintable.new_1 this))
            jset (this).scrollSelectionFormFormTypeItemIndexPaintable (assignedValue)
            assignedValue <- (fmap (\value_ -> javaCast value_ :: ItemIndexDx.ItemIndexDx) (ScrollSelectionFormHorizontalDx.new_1 this))
            jset (this).formTypeItemIndexDx (assignedValue)
        else if (formType == (jget (formTypeFactory).vERTICAL_CENTER_FORM)) then do
            assignedValue <- (fmap (\value_ -> javaCast value_ :: ItemIndexPaintable.ItemIndexPaintable) (ScrollSelectionFormVerticalPaintable.new_1 this))
            jset (this).scrollSelectionFormFormTypeItemIndexPaintable (assignedValue)
            assignedValue <- (fmap (\value_ -> javaCast value_ :: ItemIndexDx.ItemIndexDx) (ScrollSelectionFormVericalDx.new_1 this))
            jset (this).formTypeItemIndexDx (assignedValue)
        else if (formType == (jget (formTypeFactory).tEMP_HORIZONTAL_FORM)) then do
            assignedValue <- (fmap (\value_ -> javaCast value_ :: ItemIndexPaintable.ItemIndexPaintable) (ScrollSelectionFormTempHorizontalPaintable.new_1 this))
            jset (this).scrollSelectionFormFormTypeItemIndexPaintable (assignedValue)
            assignedValue <- (fmap (\value_ -> javaCast value_ :: ItemIndexDx.ItemIndexDx) (ScrollSelectionFormTempHorizontalDx.new_1 this))
            jset (this).formTypeItemIndexDx (assignedValue)
        else if (formType == (jget (formTypeFactory).nULL_FORM_TYPE)) then do
            pure ()
        else do
            javaThrow ((JavaException "Exception" (jget (formTypeFactory).uNK)))
        pure ()


paintItemHorizontal :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
paintItemHorizontal object_ a1 a2 a3 a4 a5 = jmethod object_ "paintItemHorizontal" (\() -> (paintItemHorizontal_impl (javaCast object_ :: ScrollSelectionForm))) () a1 a2 a3 a4 a5

paintItemHorizontal_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
paintItemHorizontal_super object_ a1 a2 a3 a4 a5 = (paintItemHorizontal_impl (javaCast object_ :: ScrollSelectionForm)) a1 a2 a3 a4 a5

paintItemHorizontal_impl :: ScrollSelectionForm -> Graphics.Graphics -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
paintItemHorizontal_impl this graphics index item x y = do
        width <- (ABCustomItem.getMinimumWidth item)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (((x + width) + (jget (this).border))) :: Int32) :: Int))


paintItemVertical :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
paintItemVertical object_ a1 a2 a3 a4 a5 = jmethod object_ "paintItemVertical" (\() -> (paintItemVertical_impl (javaCast object_ :: ScrollSelectionForm))) () a1 a2 a3 a4 a5

paintItemVertical_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
paintItemVertical_super object_ a1 a2 a3 a4 a5 = (paintItemVertical_impl (javaCast object_ :: ScrollSelectionForm)) a1 a2 a3 a4 a5

paintItemVertical_impl :: ScrollSelectionForm -> Graphics.Graphics -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
paintItemVertical_impl this graphics index item x y = do
        height <- (ABCustomItem.getMinimumHeight item)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (((y + height) + (jget (this).border))) :: Int32) :: Int))


paintItemTempHorizontal :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
paintItemTempHorizontal object_ a1 a2 a3 a4 a5 = jmethod object_ "paintItemTempHorizontal" (\() -> (paintItemTempHorizontal_impl (javaCast object_ :: ScrollSelectionForm))) () a1 a2 a3 a4 a5

paintItemTempHorizontal_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
paintItemTempHorizontal_super object_ a1 a2 a3 a4 a5 = (paintItemTempHorizontal_impl (javaCast object_ :: ScrollSelectionForm)) a1 a2 a3 a4 a5

paintItemTempHorizontal_impl :: ScrollSelectionForm -> Graphics.Graphics -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
paintItemTempHorizontal_impl this graphics index item x y = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


getSelectedIndexForPointHorizontalDx :: (JavaObjectClass this_) => this_ -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
getSelectedIndexForPointHorizontalDx object_ a1 a2 a3 a4 = jmethod object_ "getSelectedIndexForPointHorizontalDx" (\() -> (getSelectedIndexForPointHorizontalDx_impl (javaCast object_ :: ScrollSelectionForm))) () a1 a2 a3 a4

getSelectedIndexForPointHorizontalDx_super :: (JavaObjectClass this_) => this_ -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
getSelectedIndexForPointHorizontalDx_super object_ a1 a2 a3 a4 = (getSelectedIndexForPointHorizontalDx_impl (javaCast object_ :: ScrollSelectionForm)) a1 a2 a3 a4

getSelectedIndexForPointHorizontalDx_impl :: ScrollSelectionForm -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
getSelectedIndexForPointHorizontalDx_impl this index item dx dy = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((dx - (jget (this).halfBorder))) :: Int32) :: Int))


getSelectedIndexForPointVerticalDx :: (JavaObjectClass this_) => this_ -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
getSelectedIndexForPointVerticalDx object_ a1 a2 a3 a4 = jmethod object_ "getSelectedIndexForPointVerticalDx" (\() -> (getSelectedIndexForPointVerticalDx_impl (javaCast object_ :: ScrollSelectionForm))) () a1 a2 a3 a4

getSelectedIndexForPointVerticalDx_super :: (JavaObjectClass this_) => this_ -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
getSelectedIndexForPointVerticalDx_super object_ a1 a2 a3 a4 = (getSelectedIndexForPointVerticalDx_impl (javaCast object_ :: ScrollSelectionForm)) a1 a2 a3 a4

getSelectedIndexForPointVerticalDx_impl :: ScrollSelectionForm -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
getSelectedIndexForPointVerticalDx_impl this index item dx dy = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((dx + (jio (ScrollSelectionForm.getDiffX this item)))) :: Int32) :: Int))


getSelectedIndexForPointTempHorizontalDx :: (JavaObjectClass this_) => this_ -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
getSelectedIndexForPointTempHorizontalDx object_ a1 a2 a3 a4 = jmethod object_ "getSelectedIndexForPointTempHorizontalDx" (\() -> (getSelectedIndexForPointTempHorizontalDx_impl (javaCast object_ :: ScrollSelectionForm))) () a1 a2 a3 a4

getSelectedIndexForPointTempHorizontalDx_super :: (JavaObjectClass this_) => this_ -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
getSelectedIndexForPointTempHorizontalDx_super object_ a1 a2 a3 a4 = (getSelectedIndexForPointTempHorizontalDx_impl (javaCast object_ :: ScrollSelectionForm)) a1 a2 a3 a4

getSelectedIndexForPointTempHorizontalDx_impl :: ScrollSelectionForm -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
getSelectedIndexForPointTempHorizontalDx_impl this index item dx dy = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((dx + (jio (ScrollSelectionForm.getDiffX this item)))) :: Int32) :: Int))


append :: (JavaObjectClass this_) => this_ -> ABCustomItem.ABCustomItem -> IO (Int)
append object_ a1 = jmethod object_ "append" (\() -> (append_impl (javaCast object_ :: ScrollSelectionForm))) () a1

append_super :: (JavaObjectClass this_) => this_ -> ABCustomItem.ABCustomItem -> IO (Int)
append_super object_ a1 = (append_impl (javaCast object_ :: ScrollSelectionForm)) a1

append_impl :: ScrollSelectionForm -> ABCustomItem.ABCustomItem -> IO (Int)
append_impl this item = do
        (PaintableForm.append_super this.base item)


-- throws Exception
getSelectedItem :: (JavaObjectClass this_) => this_ -> GPoint.GPoint -> IO (ABCustomItem.ABCustomItem)
getSelectedItem object_ a1 = jmethod object_ "getSelectedItem" (\() -> (getSelectedItem_impl (javaCast object_ :: ScrollSelectionForm))) () a1

getSelectedItem_super :: (JavaObjectClass this_) => this_ -> GPoint.GPoint -> IO (ABCustomItem.ABCustomItem)
getSelectedItem_super object_ a1 = (getSelectedItem_impl (javaCast object_ :: ScrollSelectionForm)) a1

getSelectedItem_impl :: ScrollSelectionForm -> GPoint.GPoint -> IO (ABCustomItem.ABCustomItem)
getSelectedItem_impl this point = do
    javaCatchReturn $ do
        index <- (ScrollSelectionForm.getSelectedIndexForPoint this point)
        if (index /= (Prelude.negate 1)) then do
            javaReturn =<< (PaintableForm.get this index)
        else do
            javaReturn =<< (ABCustomItem.getNullInstance)


-- throws Exception
getItemIndex :: (JavaObjectClass this_) => this_ -> ABCustomItem.ABCustomItem -> IO (Int)
getItemIndex object_ a1 = jmethod object_ "getItemIndex" (\() -> (getItemIndex_impl (javaCast object_ :: ScrollSelectionForm))) () a1

getItemIndex_super :: (JavaObjectClass this_) => this_ -> ABCustomItem.ABCustomItem -> IO (Int)
getItemIndex_super object_ a1 = (getItemIndex_impl (javaCast object_ :: ScrollSelectionForm)) a1

getItemIndex_impl :: ScrollSelectionForm -> ABCustomItem.ABCustomItem -> IO (Int)
getItemIndex_impl this item = do
    javaCatchReturn $ do
        nextItem <- newIORef =<< jpure (javaNull)
        size <- (PaintableForm.size this)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            jset nextItem ((javaCast (jio (PaintableForm.get this index)) :: ABCustomItem.ABCustomItem))
            readIORef nextItem >>= \javaGuardValue_ -> when (javaGuardValue_ == item) $ do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (index) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int))


getStartIndex :: (JavaObjectClass this_) => this_ -> IO (Int)
getStartIndex object_ = jmethod object_ "getStartIndex" (\() -> (getStartIndex_impl (javaCast object_ :: ScrollSelectionForm))) ()

getStartIndex_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getStartIndex_super object_ = (getStartIndex_impl (javaCast object_ :: ScrollSelectionForm))

getStartIndex_impl :: ScrollSelectionForm -> IO (Int)
getStartIndex_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


-- throws Exception
getSelectedIndexForPoint :: (JavaObjectClass this_) => this_ -> GPoint.GPoint -> IO (Int)
getSelectedIndexForPoint object_ a1 = jmethod object_ "getSelectedIndexForPoint" (\() -> (getSelectedIndexForPoint_impl (javaCast object_ :: ScrollSelectionForm))) () a1

getSelectedIndexForPoint_super :: (JavaObjectClass this_) => this_ -> GPoint.GPoint -> IO (Int)
getSelectedIndexForPoint_super object_ a1 = (getSelectedIndexForPoint_impl (javaCast object_ :: ScrollSelectionForm)) a1

getSelectedIndexForPoint_impl :: ScrollSelectionForm -> GPoint.GPoint -> IO (Int)
getSelectedIndexForPoint_impl this point = do
    javaCatchReturn $ do
        start <- (ScrollSelectionForm.getStartIndex this)
        size <- (PaintableForm.size this)
        dx <- newIORef =<< (ScrollSelectionForm.getDx this)
        dy <- newIORef =<< (ScrollSelectionForm.getDy this)
        formTypeFactory <- (FormTypeFactory.getInstance)
        commonLabels <- (CommonLabels.getInstance)
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jget (commonLabels).sTART_LABEL))
        Control.Monad.void (StringMaker.appendint stringBuffer start)
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jio (CommonSeps.getInstance))).sPACE))
        Control.Monad.void (StringMaker.append stringBuffer (jget (commonLabels).tOTAL_LABEL))
        Control.Monad.void (StringMaker.appendint stringBuffer size)
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jio (StringMaker.toString stringBuffer)) this (ScrollSelectionForm.gET_SELECTED_INDEX))
        item <- newIORef =<< jpure (javaNull)
        width <- newIORef =<< jpure (0 :: Int)
        height <- newIORef =<< jpure (0 :: Int)
        diffX <- newIORef =<< jpure (0 :: Int)
        Control.Exception.handle (\JavaBreak -> pure ()) $ forM_ [start .. size - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (PaintableForm.get this index)
            jset item (assignedValue)
            assignedValue <- (ABCustomItem.getMinimumWidth ((jget item)))
            jset width (assignedValue)
            assignedValue <- (ABCustomItem.getMinimumHeight ((jget item)))
            jset height (assignedValue)
            assignedValue <- (ItemIndexDx.getDx ((jget (this).formTypeItemIndexDx)) index (jget item) (jget dx) (jget dy))
            jset diffX (assignedValue)
            (RectangleCollisionUtil.isInside ((jget (this).rectangleCollisionUtil)) (jget diffX) ((jget dy) - (jget (this).halfBorder)) (((jget diffX) + (jget width)) + (jget (this).border)) ((((jget dy) + (jget height)) + (jget (this).halfBorder)) + 1) (jio (GPoint.getX point)) (jio (GPoint.getY point))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (StringMaker.delete stringBuffer 0 (jio (StringMaker.length stringBuffer)))
                Control.Monad.void (StringMaker.append stringBuffer (jget (commonLabels).iTEM_LABEL))
                Control.Monad.void (StringMaker.append stringBuffer (jio (ABCustomItem.getLabel ((jget item)))))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jio (CommonSeps.getInstance))).sPACE))
                Control.Monad.void (StringMaker.append stringBuffer (jget (commonLabels).iNDEX_LABEL))
                Control.Monad.void (StringMaker.appendint stringBuffer index)
                Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jio (StringMaker.toString stringBuffer)) this (ScrollSelectionForm.gET_SELECTED_INDEX))
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (index) :: Int32) :: Int) :: Int)
            readIORef (this).base.formType >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (formTypeFactory).hORIZONTAL_FORM)) then do
                jset dx ((((jget dx) + (jget width)) + (jget (this).border)))
                readIORef dx >>= \javaGuardValue_ -> when (javaGuardValue_ > (jio (Rectangle.getMaxX ((jget (this).base.rectangle))))) $ do
                    throwIO JavaBreak
            else readIORef (this).base.formType >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (formTypeFactory).vERTICAL_CENTER_FORM)) then do
                jset dy ((((jget dy) + (jget height)) + (jget (this).border)))
                readIORef dy >>= \javaGuardValue_ -> when (javaGuardValue_ > (jio (Rectangle.getMaxY ((jget (this).base.rectangle))))) $ do
                    throwIO JavaBreak
            else readIORef (this).base.formType >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (formTypeFactory).nULL_FORM_TYPE)) then do
                pure ()
            else do
                javaThrow ((JavaException "Exception" (jget (formTypeFactory).uNK)))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int))


-- throws Exception
processInputKey :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
processInputKey object_ a1 = jmethod object_ "processInputKey" (\() -> (processInputKey_impl (javaCast object_ :: ScrollSelectionForm))) () a1

processInputKey_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
processInputKey_super object_ a1 = (processInputKey_impl (javaCast object_ :: ScrollSelectionForm)) a1

processInputKey_impl :: ScrollSelectionForm -> Int -> IO (Int)
processInputKey_impl this gameKeyCode = do
    javaCatchReturn $ do
        formTypeFactory <- (FormTypeFactory.getInstance)
        (PaintableForm.size this) >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int) :: Int)
        index <- newIORef =<< (PaintableForm.getSelectedIndex this)
        if (((jget (this).base.formType) == (jget (formTypeFactory).hORIZONTAL_FORM)) || ((jget (this).base.formType) == (jget (formTypeFactory).tEMP_HORIZONTAL_FORM))) then do
            if (gameKeyCode == Canvas.rIGHT) then do
                jset index ((jget index) + 1)
            else when (gameKeyCode == Canvas.lEFT) $ do
                jset index ((jget index) - 1)
        else readIORef (this).base.formType >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (formTypeFactory).vERTICAL_CENTER_FORM)) then do
            if (gameKeyCode == Canvas.dOWN) then do
                jset index ((jget index) + 1)
            else when (gameKeyCode == Canvas.uP) $ do
                jset index ((jget index) - 1)
        else readIORef (this).base.formType >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (formTypeFactory).nULL_FORM_TYPE)) then do
            pure ()
        else do
            javaThrow ((JavaException "Exception" (jget (formTypeFactory).uNK)))
        max <- jpure (((jio (PaintableForm.size this)) - 1))
        readIORef index >>= \javaGuardValue_ -> if (javaGuardValue_ < 0) then do
            Control.Monad.void (PaintableForm.setSelectedIndex this 0)
        else readIORef index >>= \javaGuardValue_ -> if (javaGuardValue_ > max) then do
            Control.Monad.void (PaintableForm.setSelectedIndex this max)
        else do
            Control.Monad.void (PaintableForm.setSelectedIndex this (jget index))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int))


isInForm :: (JavaObjectClass this_) => this_ -> GPoint.GPoint -> IO (Bool)
isInForm object_ a1 = jmethod object_ "isInForm" (\() -> (isInForm_impl (javaCast object_ :: ScrollSelectionForm))) () a1

isInForm_super :: (JavaObjectClass this_) => this_ -> GPoint.GPoint -> IO (Bool)
isInForm_super object_ a1 = (isInForm_impl (javaCast object_ :: ScrollSelectionForm)) a1

isInForm_impl :: ScrollSelectionForm -> GPoint.GPoint -> IO (Bool)
isInForm_impl this point = do
    javaCatchReturn $ do
        (RectangleCollisionUtil.isInside ((jget (this).rectangleCollisionUtil)) (jget (this).base.x) ((jget (this).base.y) - (jget (this).halfBorder)) ((jio (Rectangle.getMaxX ((jget (this).base.rectangle)))) + (jget (this).border)) ((jio (Rectangle.getMaxY ((jget (this).base.rectangle)))) + (jget (this).border)) (jio (GPoint.getX point)) (jio (GPoint.getY point))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (jio (StringUtil.toString ((jio (StringUtil.getInstance))) point))))) (ScrollSelectionForm.iNSIDE_FORM)))))) this (ScrollSelectionForm.iS_IN_FORM))
            javaReturn (True :: Bool)
        jpure (False)


-- throws Exception
paintItem :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
paintItem object_ a1 a2 a3 a4 a5 = jmethod object_ "paintItem" (\() -> (paintItem_impl (javaCast object_ :: ScrollSelectionForm))) () a1 a2 a3 a4 a5

paintItem_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
paintItem_super object_ a1 a2 a3 a4 a5 = (paintItem_impl (javaCast object_ :: ScrollSelectionForm)) a1 a2 a3 a4 a5

paintItem_impl :: ScrollSelectionForm -> Graphics.Graphics -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
paintItem_impl this graphics index item x y = do
        Control.Monad.void (ABCustomItem.paintXY item graphics x y)
        width <- (ABCustomItem.getMinimumWidth item)
        height <- (ABCustomItem.getMinimumHeight item)
        Control.Monad.void (Graphics.setColor graphics (jio (BasicColor.intValue ((jio (ScrollSelectionForm.getButtonBasicColor this))))))
        adjustedBorder <- jpure (3)
        Control.Monad.void (Graphics.drawRect graphics ((x - (jget (this).halfBorder)) - adjustedBorder) ((y - (jget (this).halfBorder)) - adjustedBorder) ((width + (jget (this).border)) + (jget (this).adjustedExtraBorder)) ((height + (jget (this).border)) + (jget (this).adjustedExtraBorder)))
        (ItemIndexPaintable.paint ((jget (this).scrollSelectionFormFormTypeItemIndexPaintable)) graphics index item x y)


-- throws Exception
paintUnselectedItem :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
paintUnselectedItem object_ a1 a2 a3 a4 a5 = jmethod object_ "paintUnselectedItem" (\() -> (paintUnselectedItem_impl (javaCast object_ :: ScrollSelectionForm))) () a1 a2 a3 a4 a5

paintUnselectedItem_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
paintUnselectedItem_super object_ a1 a2 a3 a4 a5 = (paintUnselectedItem_impl (javaCast object_ :: ScrollSelectionForm)) a1 a2 a3 a4 a5

paintUnselectedItem_impl :: ScrollSelectionForm -> Graphics.Graphics -> Int -> ABCustomItem.ABCustomItem -> Int -> Int -> IO (Int)
paintUnselectedItem_impl this graphics index item x y = do
        Control.Monad.void (Graphics.setColor graphics (jio (BasicColor.intValue ((jio (ScrollSelectionForm.getButtonBasicColor this))))))
        Control.Monad.void (ABCustomItem.paintUnselected item graphics x y)
        (ItemIndexPaintable.paint ((jget (this).scrollSelectionFormFormTypeItemIndexPaintable)) graphics index item x y)


getDiffX :: (JavaObjectClass this_) => this_ -> ABCustomItem.ABCustomItem -> IO (Int)
getDiffX object_ a1 = jmethod object_ "getDiffX" (\() -> (getDiffX_impl (javaCast object_ :: ScrollSelectionForm))) () a1

getDiffX_super :: (JavaObjectClass this_) => this_ -> ABCustomItem.ABCustomItem -> IO (Int)
getDiffX_super object_ a1 = (getDiffX_impl (javaCast object_ :: ScrollSelectionForm)) a1

getDiffX_impl :: ScrollSelectionForm -> ABCustomItem.ABCustomItem -> IO (Int)
getDiffX_impl this item = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


getDx :: (JavaObjectClass this_) => this_ -> IO (Int)
getDx object_ = jmethod object_ "getDx" (\() -> (getDx_impl (javaCast object_ :: ScrollSelectionForm))) ()

getDx_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getDx_super object_ = (getDx_impl (javaCast object_ :: ScrollSelectionForm))

getDx_impl :: ScrollSelectionForm -> IO (Int)
getDx_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).base.x)) :: Int32) :: Int))


getDy :: (JavaObjectClass this_) => this_ -> IO (Int)
getDy object_ = jmethod object_ "getDy" (\() -> (getDy_impl (javaCast object_ :: ScrollSelectionForm))) ()

getDy_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getDy_super object_ = (getDy_impl (javaCast object_ :: ScrollSelectionForm))

getDy_impl :: ScrollSelectionForm -> IO (Int)
getDy_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).base.y)) :: Int32) :: Int))


setButtonBasicColor :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
setButtonBasicColor object_ a1 = jmethod object_ "setButtonBasicColor" (\() -> (setButtonBasicColor_impl (javaCast object_ :: ScrollSelectionForm))) () a1

setButtonBasicColor_super :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
setButtonBasicColor_super object_ a1 = (setButtonBasicColor_impl (javaCast object_ :: ScrollSelectionForm)) a1

setButtonBasicColor_impl :: ScrollSelectionForm -> BasicColor.BasicColor -> IO (())
setButtonBasicColor_impl this buttonBasicColor = do
        jset (this).buttonBasicColor (buttonBasicColor)
        pure ()


getButtonBasicColor :: (JavaObjectClass this_) => this_ -> IO (BasicColor.BasicColor)
getButtonBasicColor object_ = jmethod object_ "getButtonBasicColor" (\() -> (getButtonBasicColor_impl (javaCast object_ :: ScrollSelectionForm))) ()

getButtonBasicColor_super :: (JavaObjectClass this_) => this_ -> IO (BasicColor.BasicColor)
getButtonBasicColor_super object_ = (getButtonBasicColor_impl (javaCast object_ :: ScrollSelectionForm))

getButtonBasicColor_impl :: ScrollSelectionForm -> IO (BasicColor.BasicColor)
getButtonBasicColor_impl this = do
        jpure ((jget (this).buttonBasicColor))


