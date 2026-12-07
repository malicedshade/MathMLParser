#import "MMLPresentationNode.h"

NSDictionary<NSString *, Class> * _Nonnull MMLPresentationNodeClasses(void);
BOOL MMLPresentationNodeHasName(id _Nullable item, NSString * _Nonnull name);
NSArray<NSString *> * _Nonnull MMLPresentationAttributeWords(id _Nullable value);

@interface MMLPresentationNode ()

+ (nullable NSString *)presentationElementName;
- (nullable NSNumber *)numberForAttribute:(nonnull NSString *)name;
- (BOOL)booleanForAttribute:(nonnull NSString *)name defaultValue:(BOOL)defaultValue;

@end

#import "MMLpOperator.h"
#import "MMLpStyle.h"

MMLpAlign MMLPresentationAlignment(id value);
MMLpGroupAlignment MMLPresentationGroupAlignment(id value, MMLpGroupAlignment fallback);
MMLpCardinalDirection MMLPresentationCarryLocation(id value);
MMLpLongDivStyle MMLPresentationLongDivisionStyle(id value);
MMLpLinebreak MMLPresentationLinebreak(id value);
MMLpLinebreakStyle MMLPresentationLinebreakStyle(id value);
MMLpIndentAlignment MMLPresentationIndentAlignment(id value);
MMLpIndentAlignmentMeta MMLPresentationIndentAlignmentOverride(id value);
MMLpLinestyle MMLPresentationLineStyle(id value);
NSArray<NSValue *> *MMLPresentationCrossouts(id value);
NSArray<NSValue *> *MMLPresentationRowAlignments(id value);
NSArray<NSValue *> *MMLPresentationColumnAlignments(id value);
NSArray<NSArray<NSValue *> *> *MMLPresentationGroupAlignments(id value);
NSArray<NSValue *> *MMLPresentationLineStyles(id value);
NSArray<NSValue *> *MMLPresentationColumnWidths(id value);
NSArray<NSNumber *> *MMLPresentationBooleans(id value);
NSArray<NSNumber *> *MMLPresentationNumbers(id value);
id MMLPresentationLineThickness(id value);
id MMLPresentationCharacterSpacing(id value);
id MMLPresentationTableAlignment(id value);
id MMLPresentationMathSize(id value);
NSValue *MMLPresentationMathVariant(id value);
