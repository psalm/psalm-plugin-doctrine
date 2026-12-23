Feature: Query
  In order to use Doctrine ORM Query safely
  As a Psalm user
  I need Psalm to know what a Query returns

  Background:
    Given I have Doctrine plugin enabled
    And I have the following code preamble
      """
      <?php
      use Doctrine\ORM\Query;

      """
    # Psalm enables cache when there's a composer.lock file
    And I have empty composer.lock

  @Query::getResult
  Scenario: Naming a Query without its type arguments
    Given I have the following code
      """
      final class Users {
        public function __construct(private Query $query) {}

        public function query(): Query {
          return $this->query;
        }
      }

      function find(Query $query): void {
        $result = $query->getResult();
        /** @psalm-check-type-exact $result = array<array-key, mixed> */
      }
      """
    When I run Psalm
    Then I see no errors

  @Query::getResult
  Scenario: Naming a Query with its type arguments
    Given I have the following code
      """
      /** @param Query<int, \DateTime> $query */
      function find(Query $query): void {
        $result = $query->getResult();
        /** @psalm-check-type-exact $result = array<int, \DateTime> */
      }
      """
    When I run Psalm
    Then I see no errors
