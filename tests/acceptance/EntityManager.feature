Feature: EntityManager
  In order to use Doctrine EntityManager safely
  As a Psalm user
  I need Psalm to typecheck EntityManager

  Background:
    Given I have Doctrine plugin enabled
    And I have the following code preamble
      """
      <?php
      use Doctrine\ORM\EntityRepository;
      use Doctrine\ORM\EntityManager;

      /** @psalm-mutable */
      interface I {}

      /**
       * @psalm-suppress InvalidReturnType
       * @return EntityManager
       * @psalm-capabilities read-props
       */
      function em() {}

      """
    # Psalm enables cache when there's a composer.lock file
    And I have empty composer.lock

  @EntityManager::getRepository
  Scenario: EntityManager returns specialized EntityRepository
    Given I have the following code
      """
      atan(em()->getRepository(I::class));
      """
    When I run Psalm
    Then I see these errors
      | Type            | Message                                                                         |
      | InvalidArgument | Argument 1 of atan expects float, but Doctrine\ORM\EntityRepository<I> provided |
    And I see no other errors

  @EntityManager::getRepository
  Scenario: Getting repository for an invalid argument
    Given I have the following code
      """
      em()->getRepository(123);
      """
    When I run Psalm
    Then I see these errors
      | Type                  | Message                                                                                             |
      | InvalidScalarArgument | Argument 1 of Doctrine\ORM\EntityManager::getRepository expects class-string, but 123 provided |
    And I see no other errors

  @EntityManager::find
  Scenario: Finding an entity
    Given I have the following code
      """
      atan(em()->find(I::class, 1));
      """
    When I run Psalm
    Then I see these errors
      | Type            | Message                                                |
      | InvalidArgument | Argument 1 of atan expects float, but I\|null provided |
    And I see no other errors

  @EntityManager::find
  Scenario: Calling find with a wrong argument type
    Given I have the following code
      """
      em()->find(123, 1);
      """
    When I run Psalm
    Then I see these errors
      | Type                  | Message                                                                                    |
      | InvalidScalarArgument | Argument 1 of Doctrine\ORM\EntityManager::find expects class-string, but 123 provided |
    And I see no other errors

  @EntityManager::getReference
  Scenario: Getting a reference
    Given I have the following code
      """
      atan(em()->getReference(I::class, 1));
      """
    When I run Psalm
    Then I see these errors
      | Type            | Message                                                |
      | InvalidArgument | Argument 1 of atan expects float, but I\|null provided |
    And I see no other errors

  @EntityManager::getReference
  Scenario: Calling getReference with a wrong argument type
    Given I have the following code
      """
      em()->getReference(123, 1);
      """
    When I run Psalm
    Then I see these errors
      | Type                  | Message                                                                                            |
      | InvalidScalarArgument | Argument 1 of Doctrine\ORM\EntityManager::getReference expects class-string, but 123 provided |
    And I see no other errors

  @EntityManager::inheritance
  Scenario: Can extend EntityManager
    Given I have the following code
      """
      /** @psalm-suppress InvalidExtendClass newer versions of doctrine/orm mark it as final */
      final class MyManager extends EntityManager {}
      """
    When I run Psalm
    Then I see no errors

  @EntityManager::find
  Scenario: Finding an entity with a lock mode
    Given I have the "doctrine/orm" package satisfying the ">= 3.0"
    And I have the following code
      """
      atan(em()->find(I::class, 1, \Doctrine\DBAL\LockMode::PESSIMISTIC_WRITE, 1));
      """
    When I run Psalm
    Then I see these errors
      | Type            | Message                                                |
      | InvalidArgument | Argument 1 of atan expects float, but I\|null provided |
    And I see no other errors

  @EntityManager::refresh
  Scenario: Refreshing an entity with a lock mode
    Given I have the "doctrine/orm" package satisfying the ">= 3.0"
    And I have the following code
      """
      function f(I $entity): void {
        em()->refresh($entity, \Doctrine\DBAL\LockMode::PESSIMISTIC_WRITE);
      }
      """
    When I run Psalm
    Then I see no errors
